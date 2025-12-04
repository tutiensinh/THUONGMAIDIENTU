<%-- File: webapp/admin/report.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <title>Báo cáo Doanh thu - Admin</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <%-- Import Chart.js --%>
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <style>
            body {
                background-color: #f8f9fc;
            }
            .card-stat {
                border-radius: 10px;
                border: none;
                color: white;
            }
            .bg-gradient-primary {
                background: linear-gradient(45deg, #4e73df, #224abe);
            }
            .bg-gradient-success {
                background: linear-gradient(45deg, #1cc88a, #13855c);
            }
        </style>
    </head>
    <body>
        <nav class="navbar navbar-dark bg-dark mb-4">
            <div class="container-fluid px-4">
                <a class="navbar-brand fw-bold" href="#">ADMIN CONTROL</a>
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-light btn-sm">
                    <i class="bi bi-arrow-left"></i> Dashboard
                </a>
            </div>
        </nav>

        <div class="container-fluid px-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="fw-bold text-dark">Báo Cáo Doanh Thu</h3>
                <%-- Nút xuất Excel --%>
                <a href="report?action=export" class="btn btn-success fw-bold">
                    <i class="bi bi-file-earmark-excel-fill"></i> Xuất Excel
                </a>
            </div>

            <fmt:setLocale value="vi_VN"/>

            <%-- Cards Tổng quan --%>
            <div class="row mb-4">
                <div class="col-md-6 mb-3">
                    <div class="card card-stat bg-gradient-primary h-100 py-2 shadow-sm">
                        <div class="card-body">
                            <div class="row no-gutters align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs fw-bold text-uppercase mb-1" style="opacity: 0.8">
                                        Tổng Doanh Thu Thực Tế</div>
                                    <div class="h2 mb-0 fw-bold">
                                        <fmt:formatNumber value="${totalRevenue}" type="currency"/>
                                    </div>
                                </div>
                                <div class="col-auto">
                                    <i class="bi bi-currency-dollar fs-1 text-white-50"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-6 mb-3">
                    <div class="card card-stat bg-gradient-success h-100 py-2 shadow-sm">
                        <div class="card-body">
                            <div class="row no-gutters align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs fw-bold text-uppercase mb-1" style="opacity: 0.8">
                                        Tổng Đơn Hàng Hoàn Thành</div>
                                    <div class="h2 mb-0 fw-bold">${totalOrders} đơn</div>
                                </div>
                                <div class="col-auto">
                                    <i class="bi bi-bag-check-fill fs-1 text-white-50"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%-- Biểu đồ --%>
            <div class="card shadow mb-4">
                <div class="card-header py-3 bg-white border-bottom-0">
                    <h6 class="m-0 fw-bold text-primary"><i class="bi bi-bar-chart-fill"></i> Biểu đồ doanh thu theo ngày</h6>
                </div>
                <div class="card-body">
                    <div class="chart-container" style="position: relative; height:450px; width:100%">
                        <canvas id="myAreaChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <%-- XỬ LÝ DỮ LIỆU JS --%>
        <script>
            // 1. Lấy dữ liệu từ JSP ném vào mảng JS
            const labels = []; // Mảng ngày
            const dataRevenue = []; // Mảng doanh thu
            const dataOrders = []; // Mảng số đơn (để hiện tooltip)

            <c:forEach var="item" items="${listStats}">
            labels.push('<fmt:formatDate value="${item.ngay}" pattern="dd/MM/yyyy"/>');
            dataRevenue.push(${item.doanhThu});
            dataOrders.push(${item.soDonHang});
            </c:forEach>

            // 2. Cấu hình Chart.js
            const ctx = document.getElementById('myAreaChart').getContext('2d');
            const myChart = new Chart(ctx, {
                type: 'bar', // Loại biểu đồ cột
                data: {
                    labels: labels,
                    datasets: [{
                            label: 'Doanh thu',
                            data: dataRevenue,
                            backgroundColor: '#4e73df', // Màu cột xanh
                            hoverBackgroundColor: '#2e59d9',
                            borderColor: '#4e73df',
                            borderRadius: 5, // Bo góc cột
                            barPercentage: 0.5, // Độ rộng cột
                        }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {display: false}, // Ẩn chú thích
                        tooltip: {// Cấu hình Tooltip giống ảnh mẫu
                            backgroundColor: "rgb(255,255,255)",
                            bodyColor: "#858796",
                            titleColor: '#6e707e',
                            titleFont: {size: 14, weight: 'bold'},
                            borderColor: '#dddfeb',
                            borderWidth: 1,
                            padding: 15,
                            displayColors: false,
                            callbacks: {
                                label: function (context) {
                                    // Format tiền tệ VNĐ trong tooltip
                                    let label = context.dataset.label || '';
                                    if (label) {
                                        label += ': ';
                                    }
                                    label += new Intl.NumberFormat('vi-VN', {style: 'currency', currency: 'VND'}).format(context.raw);
                                    return label;
                                },
                                afterLabel: function (context) {
                                    // Hiện thêm dòng số đơn hàng
                                    var count = dataOrders[context.dataIndex];
                                    return 'Số đơn hàng: ' + count;
                                }
                            }
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            grid: {borderDash: [2, 2]}, // Đường kẻ ngang nét đứt
                            ticks: {
                                callback: function (value) {
                                    // Format trục Y dạng tiền tệ gọn (ví dụ 10 tr)
                                    if (value >= 1000000)
                                        return (value / 1000000) + ' tr';
                                    return value;
                                }
                            }
                        },
                        x: {
                            grid: {display: false} // Ẩn lưới dọc
                        }
                    }
                }
            });
        </script>
    </body>
</html>