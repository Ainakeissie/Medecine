package medecine.app.messaging;

import com.rabbitmq.client.Channel;
import com.rabbitmq.client.Connection;
import com.rabbitmq.client.BuiltinExchangeType;

import java.nio.charset.StandardCharsets;

public class PatientMessageProducer {

    private static final String EXCHANGE = "exchange_patient";
    private static final String QUEUE = "id_patient";
    private static final String ROUTING_KEY = "patient";

    public static void envoyerMessage(String message) {

        try (
            Connection connection = RabbitMQConnection.connect();
            Channel channel = connection.createChannel()
        ) {
            // Déclaration de l'exchange
            channel.exchangeDeclare(
                EXCHANGE,
                BuiltinExchangeType.DIRECT,
                true
            );

            // Déclaration de la file
            channel.queueDeclare(
                QUEUE,
                true,
                false,
                false,
                null
            );

            // Liaison entre la file et l'exchange
            channel.queueBind(QUEUE, EXCHANGE, ROUTING_KEY);

            // Publication du message
            channel.basicPublish(
                EXCHANGE,
                ROUTING_KEY,
                null,
                message.getBytes(StandardCharsets.UTF_8)
            );

            System.out.println("Message envoyé : " + message);

        } catch (Exception e) {
            System.err.println("Erreur lors de l'envoi du message :");
            e.printStackTrace();
        }
    }
}