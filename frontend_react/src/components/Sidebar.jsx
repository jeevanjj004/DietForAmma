import { Link } from "react-router-dom";

function Sidebar() {
  return (
    <div
      style={{
        width: 220,
        background: "#eee",
        minHeight: "100vh",
        padding: 20
      }}
    >
      <h3>Menu</h3>

      <p><Link to="/dashboard">Dashboard</Link></p>

      <Link to="/schedules">Schedules</Link>

<Link to="/add-schedule">Add Schedule</Link>

      <p><Link to="/profile">Profile</Link></p>
    </div>
  );
}

export default Sidebar;