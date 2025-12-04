<%-- File: webapp/admin/manage-orders.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <title>Quản lý Đơn hàng - Admin</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <%-- Đường dẫn CSS phải dùng ${pageContext.request.contextPath} vì đang ở trong thư mục con --%>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>
        <%-- (Bạn có thể tạo một header.jsp riêng cho admin) --%>
        <nav class="navbar navbar-dark bg-dark">
            <div class="container">
                <a class="navbar-brand" href="#">Trang Admin</a>

                <%-- THÊM NÚT NÀY VÀO HEADER --%>
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-light btn-sm">
                    <i class="bi bi-arrow-left"></i> Quay lại Dashboard
                </a>
            </div>
        </nav>

        <main class="container my-5">
            <h2 class="fw-bold mb-4">Quản lý Đơn hàng</h2>
            <fmt:setLocale value="vi_VN"/>

            <%-- Hiển thị thông báo --%>
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    ${sessionScope.successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% session.removeAttribute("successMessage");%>
            </c:if>

            <%-- KHU VỰC BỘ LỌC --%>
            <div class="card shadow-sm border-0 mb-4">
                <div class="card-body">
                    <form action="manage-orders" method="GET" class="row g-3 align-items-end">
                        <div class="col-auto">
                            <label for="dateFilter" class="form-label fw-bold">Lọc theo ngày:</label>
                            <%-- value="${filterDate}" để giữ lại ngày đã chọn sau khi load trang --%>
                            <input type="date" class="form-control" id="dateFilter" name="dateFilter" value="${filterDate}">
                        </div>
                        <div class="col-auto">
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-filter"></i> Xem đơn hàng
                            </button>
                            <a href="manage-orders" class="btn btn-outline-secondary">
                                <i class="bi bi-arrow-counterclockwise"></i> Tất cả
                            </a>
                        </div>
                    </form>
                </div>
            </div>
            <%-- KẾT THÚC BỘ LỌC --%>

            <div class="card shadow-sm border-0">
                <%-- ... (Phần bảng giữ nguyên đến phần tbody) ... --%>

                <div class="card shadow-sm border-0">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-light">
                                    <tr>
                                        <th>Mã ĐH</th>
                                        <th>Khách hàng</th>
                                        <th>Ngày đặt</th>
                                        <th>Tổng tiền</th>
                                        <th>Trạng thái</th>
                                        <th>Chi tiết</th>
                                        <th>Cập nhật trạng thái</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="order" items="${allOrders}">
                                        <tr>
                                            <td><strong>#${order.id}</strong></td>
                                            <td>${order.hoten} <br> <small class="text-muted">${order.email}</small></td>
                                            <td><fmt:formatDate value="${order.ngaydat}" pattern="dd/MM/yyyy HH:mm"/></td>
                                            <td class="text-danger fw-bold"><fmt:formatNumber value="${order.tongtien}" type="currency"/></td>

                                            <%-- CỘT 5: HIỂN THỊ TRẠNG THÁI (BADGE MÀU) --%>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${order.trangthai == 'Chờ xử lý'}">
                                                        <span class="badge bg-warning text-dark">Chờ xử lý</span>
                                                    </c:when>
                                                    <c:when test="${order.trangthai == 'Đang giao'}">
                                                        <span class="badge bg-info text-dark">Đang giao</span>
                                                    </c:when>
                                                    <c:when test="${order.trangthai == 'Hoàn thành'}">
                                                        <span class="badge bg-success">Hoàn thành</span>
                                                    </c:when>
                                                    <c:when test="${order.trangthai == 'Hủy'}">
                                                        <span class="badge bg-danger">Hủy</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary">${order.trangthai}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>

                                            <td>
                                                <%-- Nút Xem chi tiết (Mắt xanh) --%>
                                                <button class="btn btn-info btn-sm text-white me-1" onclick="viewOrderDetail(${order.id})" title="Xem chi tiết">
                                                    <i class="bi bi-eye-fill"></i>
                                                </button>

                                                <%-- Nút In hóa đơn (Máy in xám) --%>
                                                <button class="btn btn-secondary btn-sm" onclick="printOrderInvoice(${order.id})" title="In hóa đơn">
                                                    <i class="bi bi-printer-fill"></i>
                                                </button>
                                            </td>

                                            <%-- CỘT 6: HÀNH ĐỘNG (FORM CẬP NHẬT HOẶC KHÓA) --%>
                                            <td>
                                                <c:choose>
                                                    <%-- Nếu trạng thái là Hoàn thành hoặc Hủy -> KHÓA (Chỉ hiện text) --%>
                                                    <c:when test="${order.trangthai == 'Hoàn thành' || order.trangthai == 'Hủy'}">
                                                        <span class="text-muted fst-italic">
                                                            <i class="bi bi-lock-fill"></i> Hoàn thành
                                                        </span>
                                                    </c:when>

                                                    <%-- Ngược lại -> HIỆN FORM CẬP NHẬT --%>
                                                    <c:otherwise>
                                                        <form action="${pageContext.request.contextPath}/admin/manage-orders" method="POST" class="d-flex">
                                                            <input type="hidden" name="orderId" value="${order.id}">
                                                            <select name="newStatus" class="form-select form-select-sm me-2" style="width: 140px;">
                                                                <option value="Chờ xử lý" ${order.trangthai == 'Chờ xử lý' ? 'selected' : ''}>Chờ xử lý</option>
                                                                <option value="Đang giao" ${order.trangthai == 'Đang giao' ? 'selected' : ''}>Đang giao</option>
                                                                <option value="Hoàn thành">Hoàn thành</option>
                                                                <option value="Hủy">Hủy</option>
                                                            </select>
                                                            <button type="submit" class="btn btn-primary btn-sm">Lưu</button>
                                                        </form>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
        </main>

        <div class="modal fade" id="orderDetailModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title fw-bold" id="detailModalTitle">Chi tiết đơn hàng #...</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <h6 class="fw-bold">Thông tin người nhận</h6>
                                <p class="mb-1"><i class="bi bi-person"></i> <span id="detailName">...</span></p>
                                <p class="mb-1"><i class="bi bi-envelope"></i> <span id="detailEmail">...</span></p>
                            </div>
                            <div class="col-md-6">
                                <h6 class="fw-bold">Giao hàng đến</h6>
                                <p class="mb-1"><i class="bi bi-geo-alt"></i> <span id="detailAddress">...</span></p>
                                <p class="mb-1"><i class="bi bi-calendar-event"></i> <span id="detailDate">...</span></p>
                            </div>
                        </div>

                        <h6 class="fw-bold mt-4">Danh sách sản phẩm</h6>
                        <div class="table-responsive">
                            <table class="table table-bordered align-middle">
                                <thead class="table-light">
                                    <tr>
                                        <th>Ảnh</th>
                                        <th>Sản phẩm</th>
                                        <th>Đơn giá</th>
                                        <th>SL</th>
                                        <th>Thành tiền</th>
                                    </tr>
                                </thead>
                                <tbody id="detailProductList">
                                </tbody>
                            </table>
                        </div>
                        <div class="text-end mt-3">
                            <h5 class="fw-bold text-danger">Tổng tiền: <span id="detailTotal">...</span></h5>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="invoiceModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header border-0">
                        <h5 class="modal-title">Xem trước bản in</h5>
                        <div>
                            <button class="btn btn-primary btn-sm me-2" onclick="printContent('invoiceContent')">
                                <i class="bi bi-printer"></i> Xác nhận In / Lưu PDF
                            </button>
                            <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Đóng</button>
                        </div>
                    </div>
                    <div class="modal-body bg-light">
                        <div id="invoiceContent" class="bg-white p-5 mx-auto shadow-sm" style="max-width: 800px; min-height: 600px;">

                            <div class="text-center mb-5">
                                <h2 class="fw-bold text-uppercase">Hóa Đơn Bán Hàng</h2>
                                <h5 class="fw-bold mt-2">NINH BÌNH STORE</h5>
                                <p class="small mb-0">Đ/c: Xã Ninh Xuân, Huyện Hoa Lư, Tỉnh Ninh Bình</p>
                                <p class="small">Hotline: 1900 1234 - Website: ninhbinhstore.com</p>
                            </div>

                            <div class="row mb-4 small">
                                <div class="col-6">
                                    <p class="mb-1"><strong>Khách hàng:</strong> <span id="invName">...</span></p>
                                    <p class="mb-1"><strong>Email:</strong> <span id="invEmail">...</span></p>
                                    <p class="mb-1"><strong>Địa chỉ:</strong> <span id="invAddress">...</span></p>
                                </div>
                                <div class="col-6 text-end">
                                    <p class="mb-1"><strong>Mã đơn:</strong> <span id="invId">...</span></p>
                                    <p class="mb-1"><strong>Ngày đặt:</strong> <span id="invDate">...</span></p>
                                </div>
                            </div>

                            <table class="table table-bordered small">
                                <thead>
                                    <tr class="text-center">
                                        <th>STT</th>
                                        <th>Tên Sản Phẩm</th>
                                        <th>SL</th>
                                        <th>Đơn Giá</th>
                                        <th>Thành Tiền</th>
                                    </tr>
                                </thead>
                                <tbody id="invBody">
                                </tbody>
                                <tfoot>
                                    <tr>
                                        <td colspan="4" class="text-end fw-bold">Tổng Cộng:</td>
                                        <td class="fw-bold text-end" id="invTotal">...</td>
                                    </tr>
                                </tfoot>
                            </table>

                            <div class="row mt-5 text-center small">
                                <div class="col-6 offset-6">
                                    <p class="fw-bold mb-5">Người bán hàng</p>
                                    <p class="fst-italic">(Ký, ghi rõ họ tên)</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                                // Định dạng tiền tệ VNĐ
                                const formatter = new Intl.NumberFormat('vi-VN', {
                                    style: 'currency',
                                    currency: 'VND'
                                });

                                // Hàm gọi AJAX lấy dữ liệu chi tiết
                                function fetchOrderData(orderId, callback) {
                                    fetch('${pageContext.request.contextPath}/admin/order-detail?id=' + orderId)
                                            .then(response => response.json())
                                            .then(data => callback(data))
                                            .catch(error => console.error('Lỗi:', error));
                                }

                                // 1. Xử lý Xem Chi Tiết
                                function viewOrderDetail(orderId) {
                                    fetchOrderData(orderId, (order) => {
                                        // Điền thông tin chung
                                        document.getElementById('detailModalTitle').innerText = 'Chi tiết đơn hàng #' + order.id;
                                        document.getElementById('detailName').innerText = order.hoten;
                                        document.getElementById('detailEmail').innerText = order.email;
                                        document.getElementById('detailAddress').innerText = order.diachi;
                                        document.getElementById('detailDate').innerText = order.ngaydat;
                                        document.getElementById('detailTotal').innerText = formatter.format(order.tongtien);

                                        // Điền danh sách sản phẩm
                                        let html = '';
                                        order.items.forEach(item => {
                                            html += `
                    <tr>
                        <td><img src="${pageContext.request.contextPath}/\${item.hinhanh}" width="50"></td>
                        <td>\${item.tensp}</td>
                        <td>\${formatter.format(item.dongia)}</td>
                        <td class="text-center">\${item.soluong}</td>
                        <td class="fw-bold text-danger">\${formatter.format(item.dongia * item.soluong)}</td>
                    </tr>
                `;
                                        });
                                        document.getElementById('detailProductList').innerHTML = html;

                                        // Mở Modal
                                        new bootstrap.Modal(document.getElementById('orderDetailModal')).show();
                                    });
                                }

                                // 2. Xử lý In Hóa Đơn
                                function printOrderInvoice(orderId) {
                                    fetchOrderData(orderId, (order) => {
                                        // Điền thông tin hóa đơn
                                        document.getElementById('invId').innerText = '#' + order.id;
                                        document.getElementById('invName').innerText = order.hoten;
                                        document.getElementById('invEmail').innerText = order.email;
                                        document.getElementById('invAddress').innerText = order.diachi;
                                        document.getElementById('invDate').innerText = order.ngaydat;
                                        document.getElementById('invTotal').innerText = formatter.format(order.tongtien);

                                        let html = '';
                                        order.items.forEach((item, index) => {
                                            html += `
                    <tr>
                        <td class="text-center">\${index + 1}</td>
                        <td>\${item.tensp}</td>
                        <td class="text-center">\${item.soluong}</td>
                        <td class="text-end">\${formatter.format(item.dongia)}</td>
                        <td class="text-end">\${formatter.format(item.dongia * item.soluong)}</td>
                    </tr>
                `;
                                        });
                                        document.getElementById('invBody').innerHTML = html;

                                        new bootstrap.Modal(document.getElementById('invoiceModal')).show();
                                    });
                                }

                                // 3. Hàm thực hiện lệnh In (Chỉ in vùng hóa đơn)
                                function printContent(elId) {
                                    var restorepage = document.body.innerHTML;
                                    var printcontent = document.getElementById(elId).innerHTML;

                                    // Tạo một trang trắng chỉ chứa hóa đơn để in
                                    document.body.innerHTML = printcontent;
                                    window.print();

                                    // Khôi phục lại trang web cũ sau khi in xong
                                    document.body.innerHTML = restorepage;
                                    location.reload(); // Reload lại để khôi phục các event listener của JS
                                }
        </script>
    </body>
</html>