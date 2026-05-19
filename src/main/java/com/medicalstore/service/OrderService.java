package com.medicalstore.service;

import com.medicalstore.model.OrderRecord;
import com.medicalstore.util.AppPaths;
import com.medicalstore.util.FileUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class OrderService {
    private static final String FILE_PATH = AppPaths.getOrdersFilePath();

    public void addOrder(OrderRecord order) throws IOException {
        String line = order.getId() + "|" +
                order.getCustomerName() + "|" +
                order.getMedicineName() + "|" +
                order.getQuantity() + "|" +
                order.getTotalAmount() + "|" +
                order.getStatus();
        FileUtil.writeLine(FILE_PATH, line, true);
    }

    public List<OrderRecord> getAllOrders() throws IOException {
        List<String> lines = FileUtil.readAllLines(FILE_PATH);
        List<OrderRecord> orders = new ArrayList<>();

        for (String line : lines) {
            String[] parts = line.split("\\|", -1);
            if (parts.length == 6) {
                OrderRecord order = new OrderRecord();
                order.setId(parts[0]);
                order.setCustomerName(parts[1]);
                order.setMedicineName(parts[2]);
                order.setQuantity(Integer.parseInt(parts[3]));
                order.setTotalAmount(Double.parseDouble(parts[4]));
                order.setStatus(parts[5]);
                orders.add(order);
            }
        }
        return orders;
    }

    public OrderRecord getOrderById(String id) throws IOException {
        for (OrderRecord order : getAllOrders()) {
            if (order.getId().equalsIgnoreCase(id)) {
                return order;
            }
        }
        return null;
    }

    public void updateOrder(OrderRecord updatedOrder) throws IOException {
        List<OrderRecord> orders = getAllOrders();
        List<String> updatedLines = new ArrayList<>();

        for (OrderRecord order : orders) {
            OrderRecord current = order.getId().equalsIgnoreCase(updatedOrder.getId()) ? updatedOrder : order;
            updatedLines.add(current.getId() + "|" +
                    current.getCustomerName() + "|" +
                    current.getMedicineName() + "|" +
                    current.getQuantity() + "|" +
                    current.getTotalAmount() + "|" +
                    current.getStatus());
        }

        FileUtil.overwriteFile(FILE_PATH, updatedLines);
    }

    public void deleteOrder(String id) throws IOException {
        List<OrderRecord> orders = getAllOrders();
        List<String> updatedLines = new ArrayList<>();

        for (OrderRecord order : orders) {
            if (!order.getId().equalsIgnoreCase(id)) {
                updatedLines.add(order.getId() + "|" +
                        order.getCustomerName() + "|" +
                        order.getMedicineName() + "|" +
                        order.getQuantity() + "|" +
                        order.getTotalAmount() + "|" +
                        order.getStatus());
            }
        }

        FileUtil.overwriteFile(FILE_PATH, updatedLines);
    }

    public String generateNextOrderId() throws IOException {
        int max = 0;
        for (OrderRecord order : getAllOrders()) {
            try {
                int num = Integer.parseInt(order.getId().substring(1));
                if (num > max) {
                    max = num;
                }
            } catch (Exception ignored) {
            }
        }
        return String.format("O%03d", max + 1);
    }
}