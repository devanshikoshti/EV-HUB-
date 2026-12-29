import { useState } from "react";
import { useNavigate } from "react-router-dom";
import "./Login.css";

function Login() {
  // These remember what the user types
  const [role, setRole] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [message, setMessage] = useState("");
  const navigate = useNavigate(); // used to open another page

  async function handleLogin(event) {
    event.preventDefault(); // stop the page from reloading

    if (role !== "Admin") {
      setMessage("Only Admin login is ready right now.");
      return;
    }

    try {
      const response = await fetch("http://localhost:8080/api/admin/login", {
        method: "POST",
        body: new URLSearchParams({ email, password }),
        credentials: "include", // keep the login cookie
      });
      const result = await response.text();

      if (result === "success") {
        navigate("/admin"); // open the admin panel
      } else {
        setMessage("Wrong email or password");
      }
    } catch {
      setMessage("Cannot reach the server. Is the backend running?");
    }
  }

  return (
    <div className="login">
      <h1>EV HUB</h1>
      <h2>Login</h2>

      <form onSubmit={handleLogin}>
        <label>Select Role</label>
        <select value={role} onChange={(e) => setRole(e.target.value)}>
          <option value="">Select Role</option>
          <option>Member</option>
          <option>Admin</option>
          <option>CPO</option>
        </select>

        <label>Email</label>
        <input type="email" placeholder="Enter Email" required
          value={email} onChange={(e) => setEmail(e.target.value)} />

        <label>Password</label>
        <input type="password" placeholder="Enter Password" required
          value={password} onChange={(e) => setPassword(e.target.value)} />

        <button type="submit">Login</button>
      </form>

      <p>{message}</p>
      <p>Don't have an account? Register</p>
    </div>
  );
}

export default Login;
