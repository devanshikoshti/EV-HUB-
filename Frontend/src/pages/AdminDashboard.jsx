import { useState } from "react";
import "./AdminDashboard.css";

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

const CARDS = [
  { title: "Total Members", value: 250, note: "Registered users" },
  { title: "Total CPOs", value: 35, note: "Charging operators" },
  { title: "EV Listings", value: 120, note: "Used electric vehicles" },
  { title: "Charging Stations", value: 48, note: "Listed stations" },
];

const START_REQUESTS = [
  { id: 101, type: "EV Listing", user: "Member", status: "Pending" },
  { id: 102, type: "Charging Station", user: "CPO", status: "Pending" },
  { id: 103, type: "EV Listing", user: "Member", status: "Pending" },
];

function AdminDashboard() {
  const [page, setPage] = useState("Dashboard");
  const [requests, setRequests] = useState(START_REQUESTS);

  function updateStatus(id, status) {
    setRequests(requests.map((r) => (r.id === id ? { ...r, status } : r)));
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
        </nav>
      </aside>

      <main className="main-content">
        <header className="header">
          <h2>{page}</h2>
          <p>Welcome, Admin</p>
        </header>

        {page === "Dashboard" ? (
          <>
            <div className="cards">
              {CARDS.map((card) => (
                <div className="card" key={card.title}>
                  <h3>{card.title}</h3>
                  <strong>{card.value}</strong>
                  <p>{card.note}</p>
                </div>
              ))}
            </div>

            <section className="recent">
              <h2>Pending Approvals</h2>
              <table>
                <thead>
                  <tr>
                    <th>Request ID</th>
                    <th>Request Type</th>
                    <th>User</th>
                    <th>Status</th>
                    <th>Action</th>
                  </tr>
                </thead>
                <tbody>
                  {requests.map((r) => (
                    <tr key={r.id}>
                      <td>#{r.id}</td>
                      <td>{r.type}</td>
                      <td>{r.user}</td>
                      <td>
                        <span className={"badge " + r.status.toLowerCase()}>
                          {r.status}
                        </span>
                      </td>
                      <td>
                        {r.status === "Pending" && (
                          <>
                            <button className="approve" onClick={() => updateStatus(r.id, "Approved")}>
                              Approve
                            </button>
                            <button className="reject" onClick={() => updateStatus(r.id, "Rejected")}>
                              Reject
                            </button>
                          </>
                        )}
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </section>
          </>
        ) : (
          <section className="recent">
            <p>The {page} page is not built yet.</p>
          </section>
        )}
      </main>
    </div>
  );
}

export default AdminDashboard;