import { useEffect, useState } from "react";
import { useNavigate } from "react-router-dom";

const API = "http://localhost:8080/api/admin/vehicles";

function EVListings() {
  const [vehicles, setVehicles] = useState([]);
  const [message, setMessage] = useState("");
  const navigate = useNavigate();

  // Get all vehicles from the backend
  async function loadVehicles() {
    try {
      const response = await fetch(API, { credentials: "include" });
      if (response.status === 401) return navigate("/"); // not logged in
      if (!response.ok) throw new Error();
      setVehicles(await response.json());
    } catch {
      setMessage("Could not load vehicles. Is the backend running?");
    }
  }

  // Run once, when the page opens
  useEffect(() => {
    loadVehicles();
  }, []);

  // action is "approve" or "reject"
  async function changeStatus(id, action) {
    try {
      const response = await fetch(`${API}/${id}/${action}`, {
        method: "PUT",
        credentials: "include",
      });
      if (response.status === 401) return navigate("/");
      if (!response.ok) throw new Error();
      setMessage(await response.text());
      loadVehicles();
    } catch {
      setMessage("Could not update the vehicle.");
    }
  }

  return (
    <section className="recent">
      <p>{message}</p>
      <table>
        <thead>
          <tr>
            <th>ID</th>
            <th>Vehicle</th>
            <th>City</th>
            <th>Price</th>
            <th>Status</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          {vehicles.map((v) => (
            <tr key={v.vehicleId}>
              <td>{v.vehicleId}</td>
              <td>{v.brand} {v.model}</td>
              <td>{v.city}</td>
              <td>₹{v.price.toLocaleString("en-IN")}</td>
              <td>
                <span className={"badge " + v.verifyStatus}>{v.verifyStatus}</span>
              </td>
              <td>
                {v.verifyStatus === "pending" && (
                  <>
                    <button className="approve" onClick={() => changeStatus(v.vehicleId, "approve")}>
                      Approve
                    </button>
                    <button className="reject" onClick={() => changeStatus(v.vehicleId, "reject")}>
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

export default EVListings;
