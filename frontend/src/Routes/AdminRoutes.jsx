// src/Admin/Routes/AdminRoutes.jsx

import React from "react";
import { Route, Routes } from "react-router-dom";
import Dashboard from "../Admin/Views/Admin";
import CreateProductForm from "../Admin/componets/createProduct/CreateProductFrom";
import UpdateProductForm from "../Admin/componets/updateProduct/UpdateProduct";
import ProductsTable from "../Admin/componets/Products/ProductsTable";
import OrdersTable from "../Admin/componets/Orders/OrdersTable";
import Customers from "../Admin/componets/customers/customers";

const AdminRoutes = () => {
  return (
    <Routes>
      <Route path="/" element={<Dashboard />} />
      <Route path="/product/create" element={<CreateProductForm />} />
      <Route path="/product/update/:productId" element={<UpdateProductForm />} />
      <Route path="/products" element={<ProductsTable />} />
      <Route path="/orders" element={<OrdersTable />} />
      <Route path="/customers" element={<Customers />} />
    </Routes>
  );
};

export default AdminRoutes;
