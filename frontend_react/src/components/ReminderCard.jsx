function ReminderCard({ title, time }) {
  return (
    <div
      style={{
        border: "1px solid #ccc",
        padding: 15,
        marginBottom: 10,
        borderRadius: 10
      }}
    >
      <h3>{title}</h3>

      <p>{time}</p>
    </div>
  );
}

export default ReminderCard;