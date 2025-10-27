
import Box from "@mui/material/Box";
import Modal from "@mui/material/Modal";
import RegisterUserForm from "./Register";
import { useEffect, useState } from "react";
import LoginUserForm from "./Login";
import { useLocation } from "react-router-dom";
import { useSelector } from "react-redux";

const style = {
  position: "absolute",
  top: "50%",
  left: "50%",
  transform: "translate(-50%, -50%)",
  width: 500,
  bgcolor: "background.paper",
  boxShadow: 24,
  p: 4,
};

export default function AuthModal({ handleClose, open }) {
  const location = useLocation();
  const { auth } = useSelector((store) => store);
  const [isLoginForm, setIsLoginForm] = useState(location.pathname === "/login");

  useEffect(() => {
    if (auth.user) handleClose();
  }, [auth.user]);

  useEffect(() => {
    // Update the form based on the pathname
    if (location.pathname === "/login") {
      setIsLoginForm(true);
    } else if (location.pathname === "/register") {
      setIsLoginForm(false);
    }
  }, [location.pathname]);

  return (
    <Modal
      open={open}
      onClose={handleClose}
      aria-labelledby="modal-modal-title"
      aria-describedby="modal-modal-description"
    >
      <Box className="rounded-md" sx={style}>
        {isLoginForm ? <LoginUserForm /> : <RegisterUserForm />}
      </Box>
    </Modal>
  );
}
