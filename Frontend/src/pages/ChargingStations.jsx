import { useEffect, useState } from "react";
import { useNavigate } from "react-router-dom";

const API = "http://localhost:8080/api/admin/charging-points";

function ChargingStations() {
  const [points, setPoints] = useState([]);   // list shown in the table
  const [message, setMessage] = useState(""); // result or error text
  const navigate = useNavigate();

  // Get all charging points from the backend
  async function loadPoints() {
    try {
      const response = await fetch(API, { credentials: "include" });
      if (response.status === 401) return navigate("/"); // not logged in
      if (!response.ok) throw new Error();
      setPoints(await response.json());
    } catch {
      setMessage("Could not load charging stations. Is the backend running?");
    }
  }

  // Run once, when the page opens
  useEffect(() => {
    loadPoints();
  }, []);

  // action is "verify" or "reject"
  async function changeStatus(id, action) {
    try {
      const response = await fetch(`${API}/${id}/${action}`, {
        method: "PUT",
        credentials: "include",
      });
      if (response.status === 401) return navigate("/");
      if (!response.ok) throw new Error();
      setMessage(await response.text());
      loadPoints(); // reload to show the new status
    } catch {
      setMessage("Could not update the charging station.");
    }
  }

  return (
    <section className="recent">
      <p>{message}</p>
      <table>
        <thead>
          <tr>
            <th>ID</th>
            <th>Station</th>
            <th>City</th>
            <th>Status</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          {points.map((p) => (
            <tr key={p.cpId}>
              <td>{p.cpId}</td>
              <td>{p.stationName}</td>
              <td>{p.city}</td>
              <td>
                {/* "verified" uses the same green style as "approved" */}
                <span className={"badge " + (p.verifyStatus === "verified" ? "approved" : p.verifyStatus)}>
                  {p.verifyStatus}
                </span>
              </td>
              <td>
                {p.verifyStatus === "pending" && (
                  <>
                    <button className="approve" onClick={() => changeStatus(p.cpId, "verify")}>
                      Verify
                    </button>
                    <button className="reject" onClick={() => changeStatus(p.cpId, "reject")}>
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
  );
}

export default ChargingStations;
