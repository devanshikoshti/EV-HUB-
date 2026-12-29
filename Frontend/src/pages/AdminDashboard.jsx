import { useState } from "react";
import "./AdminDashboard.css";
import EVListings from "./EVListings";
import ChargingStations from "./ChargingStations";
import { useNavigate } from "react-router-dom";

const MENU = [
  "Dashboard",
  "Manage Members",
  "Manage CPOs",
  "EV Listings",
  "Charging Stations",
  "Advertisement Plans",
  "Payments",
  "Complaints",
  "Feedback",
];

// Dummy numbers for now
const CARDS = [
  { title: "Total Members", value: 250, note: "Registered users" },
  { title: "Total CPOs", value: 35, note: "Charging operators" },
  { title: "EV Listings", value: 120, note: "Used electric vehicles" },
  { title: "Charging Stations", value: 48, note: "Listed stations" },
];

function AdminDashboard() {
  const [page, setPage] = useState("Dashboard"); // which menu item is open

  const navigate = useNavigate();

async function logout() {
  await fetch("http://localhost:8080/api/admin/logout", {
    method: "POST",
    credentials: "include",
  });
  navigate("/"); // back to the login page
}

  // Decide what to show on the right side
  function showPage() {
    if (page === "Dashboard") {
      return (
        <div className="cards">
          {CARDS.map((card) => (
            <div className="card" key={card.title}>
              <h3>{card.title}</h3>
              <strong>{card.value}</strong>
              <p>{card.note}</p>
            </div>
          ))}
        </div>
      );
    }

    if (page === "EV Listings") {
      return <EVListings />;
    }

        if (page === "Charging Stations")
           {
      return <ChargingStations />;
    }

    return (
      <section className="recent">
        <p>The {page} page is not built yet.</p>
      </section>
    );
  }

  return (
    <div className="dashboard">
      <aside className="sidebar">
        <h1>EV HUB</h1>
        <p className="admin-title">Admin Panel</p>
        <nav>
          {MENU.map((item) => (
            <button
              key={item}
              className={page === item ? "active" : ""}
              onClick={() => setPage(item)}
            >
              {item}
            </button>
          ))}
          <button onClick={logout}>Logout</button>
        </nav>
      </aside>

      <main className="main-content">
        <header className="header">
          <h2>{page}</h2>
          <p>Welcome, Admin</p>
        </header>

        {showPage()}
      </main>
    </div>
  );
}

export default AdminDashboard;
