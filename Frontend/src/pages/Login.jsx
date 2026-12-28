
import React from 'react';
import './Login.css';

function Login() {
    return (
        <div className="login">
            <h1>EV HUB</h1>
            <h2>Login</h2>

            <form>
                <label>Select Role</label>
                <select>
                    <option>Select Role</option>
                    <option>Member</option>
                    <option>Admin</option>
                    <option>CPO</option>
                </select>

                <label>Email</label>
                <input type="email" placeholder="Enter Email" />

                <label>Password</label>
                <input type="password" placeholder="Enter Password" />

                <button type="submit">Login</button>
            </form>

            <p>Don't have an account? Register</p>
        </div>
    );
}

export default Login;
