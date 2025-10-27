import * as React from "react";
import Box from "@mui/material/Box";
import Drawer from "@mui/material/Drawer";
import CssBaseline from "@mui/material/CssBaseline";
import Toolbar from "@mui/material/Toolbar";
import List from "@mui/material/List";
import Divider from "@mui/material/Divider";
import ListItem from "@mui/material/ListItem";
import ListItemText from "@mui/material/ListItemText";
import ListItemButton from "@mui/material/ListItemButton";
import { ThemeProvider } from "@emotion/react";
import useMediaQuery from "@mui/material/useMediaQuery";
import { useTheme } from "@mui/material/styles";
import ListItemIcon from "@mui/material/ListItemIcon";
import LogoutIcon from '@mui/icons-material/Logout';
import { customTheme } from "../theme/customTheme";
import AdminNavbar from "../Navigation/AdminNavbar";
import { useNavigate } from "react-router-dom";

import './AdminPannel.css'

import GridViewTwoToneIcon from '@mui/icons-material/GridViewTwoTone';
import InventoryIcon from '@mui/icons-material/Inventory';
import PersonIcon from '@mui/icons-material/Person';
import ShoppingCartIcon from '@mui/icons-material/ShoppingCart';
import AddIcon from '@mui/icons-material/Add';
import UpgradeIcon from '@mui/icons-material/Upgrade';
import { useLocation } from "react-router-dom";
import AdminRoutes from "../../Routes/AdminRoutes";

const drawerWidth = 240;

const menu = [
  {name:"Dashboard",path:"/admin"},
  {name:"Orders",path:"/admin/orders"},
  {name:"Products",path:"/admin/products"},
  {name:"Add Product",path:"/admin/product/create"},
  {name:"Customers",path:"/admin/customers"},
];

export default function AdminPannel() {
  const theme = useTheme();
  const isLargeScreen = useMediaQuery(theme.breakpoints.up("lg"));
  const [sideBarVisible, setSideBarVisible] = React.useState(false);
  const navigate=useNavigate();
  const location = useLocation()

  const handleLogout = () => {
      navigate("/")
    };

  const drawer = (
    <Box
      sx={{
        overflow: "auto",
        display: "flex",
        flexDirection: "column",
        justifyContent: "space-between",
      }}
    >
      {isLargeScreen && <Toolbar />}
      <List>
        {menu.map((item, index) => (
          <ListItem key={item.name} disablePadding onClick={()=>navigate(item.path)}>
            <ListItemButton sx={{ 
              backgroundColor: location.pathname === item.path ? '#9155FD' : 'transparent',
              transition: 'background-color 0.3s ease',
              '&:hover': { 
                backgroundColor: '#9155FD' 
              }
            }}>
              <ListItemIcon>
                {index === 0 ? <GridViewTwoToneIcon /> : index === 1 ? <ShoppingCartIcon /> : 
                  index === 2 ? <InventoryIcon /> : index === 3 ? <AddIcon /> : 
                  index === 4 ? <PersonIcon /> : <UpgradeIcon />}
              </ListItemIcon>
              <ListItemText primary={item.name} />
            </ListItemButton>
          </ListItem>
        ))}
      </List>

      <List sx={{ position: "absolute", bottom: 0, width: "100%" }}>
        <Divider />
        {["Home"].map((text, index) => (
          <ListItem key={index} disablePadding onClick={handleLogout}>
            <ListItemButton sx={{ 
              transition: 'background-color 0.5s ease', // Adds the transition
              '&:hover': { 
                backgroundColor: '#9155FD' 
              }
            }}>
              <ListItemIcon>
                <LogoutIcon />
              </ListItemIcon>
              <ListItemText primary={text} />
            </ListItemButton>
          </ListItem>
        ))}
      </List>
    </Box>
  );

  const handleSideBarViewInMobile = () => {
    setSideBarVisible(true);
  };

  const handleCloseSideBar = () => {
    setSideBarVisible(false);
  };

  const drawerVariant = isLargeScreen ? "permanent" : "temporary";

  return (
    <ThemeProvider theme={customTheme}>
      <Box sx={{ display: `${isLargeScreen ? "flex" : "block"}` }}>
        <CssBaseline />
        <AdminNavbar handleSideBarViewInMobile={handleSideBarViewInMobile} />

        <Drawer
          variant={drawerVariant}
          sx={{
            width: drawerWidth,
            flexShrink: 0,
            [`& .MuiDrawer-paper`]: {
              width: drawerWidth,
              boxSizing: "border-box",
              ...(drawerVariant === "temporary" && {
                top: 0,
                [`& .MuiPaper-root.MuiDrawer-paperAnchorTop.MuiDrawer-paperTemporary`]:
                  {
                    position: "fixed",
                    left: 0,
                    right: 0,
                    height: "100%",
                    zIndex: (theme) => theme.zIndex.drawer + 2,
                  },
              }),
            },
          }}
          open={isLargeScreen || sideBarVisible}
          onClose={handleCloseSideBar}
        >
          {drawer}
        </Drawer>

        <Box className="adminContainer" component="main" sx={{ flexGrow: 1, backgroundColor: 'white' }}>
          <Toolbar />

          {/* Admin Routes */}
          <AdminRoutes />   
        </Box>
      </Box>
    </ThemeProvider>
  );
}