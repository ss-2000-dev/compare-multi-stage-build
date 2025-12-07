// import * as React from "react";
import Button from "@mui/material/Button";
import AppBar from "@mui/material/AppBar";
import Toolbar from "@mui/material/Toolbar";
import Typography from "@mui/material/Typography";

function App() {
  return (
    <>
      <AppBar position="static">
        <Toolbar>
          <Typography variant="h6">MUI Sample</Typography>
        </Toolbar>
      </AppBar>

      <div style={{ padding: 24 }}>
        <h2>Vite + React + MUI</h2>
        <Button variant="contained">Click me</Button>
      </div>
    </>
  );
}

export default App;
