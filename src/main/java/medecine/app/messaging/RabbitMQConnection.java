package medecine.app.messaging;

import com.rabbitmq.client.Connection;
import com.rabbitmq.client.ConnectionFactory;

import java.io.IOException;
import java.util.concurrent.TimeoutException;

public class RabbitMQConnection {

    // Paramètres de connexion au serveur RabbitMQ
    private static final String HOST = "localhost";
    private static final int PORT = 5672;
    private static final String USERNAME = "guest";
    private static final String PASSWORD = "guest";

    public static Connection connect() throws IOException, TimeoutException {

        // 1. Création de la fabrique de connexions
        ConnectionFactory factory = new ConnectionFactory();

        // 2. Configuration de la connexion
        factory.setHost(HOST);
        factory.setPort(PORT);
        factory.setUsername(USERNAME);
        factory.setPassword(PASSWORD);

        // 3. Établissement de la connexion
        return factory.newConnection();
    }
}