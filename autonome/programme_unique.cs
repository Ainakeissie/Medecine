using System;
using System.IO;
using System.Text.Json;
using System.Threading.Tasks;
using QRCoder;
using RabbitMQ.Client;
using RabbitMQ.Client.Events;

class ProgrammeUnique
{
    private const string Exchange = "exchange_patient";
    private const string Queue = "id_patient";
    private const string RoutingKey = "patient";

    static async Task Main(string[] args)
    {
        await EcouterRabbitMQAsync();
    }

    private static async Task EcouterRabbitMQAsync()
    {
        var factory = new ConnectionFactory
        {
            HostName = "localhost",
            Port = 5672,
            UserName = "guest",
            Password = "guest"
        };

        await using var connection = await factory.CreateConnectionAsync();
        await using var channel = await connection.CreateChannelAsync();

        // Ces noms correspondent au producteur Java.
        await channel.ExchangeDeclareAsync(
            Exchange,
            ExchangeType.Direct,
            durable: true,
            autoDelete: false,
            arguments: null
        ); 
        await channel.QueueDeclareAsync(
            Queue,
            durable: true,
            exclusive: false,
            autoDelete: false,
            arguments: null
        );
        await channel.QueueBindAsync(Queue, Exchange, RoutingKey, arguments: null);

        var consumer = new AsyncEventingBasicConsumer(channel);
        consumer.ReceivedAsync += async (_, ea) =>
        {
            try
            {
                // Copier le corps pendant le callback RabbitMQ.
                byte[] body = ea.Body.ToArray();
                using JsonDocument document = JsonDocument.Parse(body);
                long idPatient = document.RootElement
                    .GetProperty("id_patient")
                    .GetInt64();

                GenererQrCode(idPatient);

                // Confirme le message seulement après la génération du QR code.
                await channel.BasicAckAsync(ea.DeliveryTag, multiple: false);
            }
            catch (Exception ex)
            {
                Console.Error.WriteLine($"Erreur lors du traitement du message : {ex.Message}");
                await channel.BasicNackAsync(
                    ea.DeliveryTag,
                    multiple: false,
                    requeue: false);
            }
        };

        await channel.BasicConsumeAsync(Queue, autoAck: false, consumer);
        Console.WriteLine("En écoute RabbitMQ. Ctrl+C pour arrêter.");

        await Task.Delay(Timeout.Infinite);
    }

    private static void GenererQrCode(long idPatient)
    {
        string contenuQrCode = $"http://172.20.10.5:8081/patient/{idPatient}";

        using QRCodeGenerator generateur = new QRCodeGenerator();
        using QRCodeData donnees = generateur.CreateQrCode(
            contenuQrCode,
            QRCodeGenerator.ECCLevel.Q);

        PngByteQRCode qrCode = new PngByteQRCode(donnees);
        byte[] image = qrCode.GetGraphic(20);

        string nomFichier = Path.Combine(
            "/usr/local/cdn/patient/",
            $"[{idPatient}]",
            "qrcode",
            $"[{idPatient}]-qrcode.png");

        string dossier = Path.GetDirectoryName(nomFichier)!;
        Directory.CreateDirectory(dossier);
        File.WriteAllBytes(nomFichier, image);

        Console.WriteLine($"QR code du patient {idPatient} généré.");
    }
}
