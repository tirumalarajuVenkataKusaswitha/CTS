using Confluent.Kafka;

var config = new ProducerConfig
{
    BootstrapServers = "localhost:9092"
};

using var producer = new ProducerBuilder<Null, string>(config).Build();

Console.WriteLine("Kafka Producer Started");
Console.WriteLine("Type messages (type exit to quit)");

while (true)
{
    string? message = Console.ReadLine();

    if (message == null)
        continue;

    if (message.ToLower() == "exit")
        break;

    await producer.ProduceAsync(
        "ChatTopic",
        new Message<Null, string>
        {
            Value = message
        });

    Console.WriteLine($"Sent: {message}");
}