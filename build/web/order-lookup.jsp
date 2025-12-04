<%-- File: order-lookup.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <title>Tra cứu đơn hàng - NinhBinhStore</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <jsp:include page="header.jsp"><jsp:param name="title" value="Tra cứu"/></jsp:include>

            <main class="container my-5" style="max-width: 600px;">
                <div class="card p-4 p-md-5 shadow-sm border-0">
                    <h2 class="fw-bold mb-4 text-center">Tra cứu đơn hàng</h2>
                    <p class="text-muted text-center">Vui lòng nhập Mã đơn hàng cần tra cứu (Ví dụ: 102):</p>
                    <form action="OrderLookupServlet" method="POST">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Mã đơn hàng</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light"><i class="bi bi-upc-scan"></i></span>
                                <%-- Đổi type thành text hoặc number, name thành orderId --%>
                            <input type="number" class="form-control form-control-lg" name="orderId" 
                                   placeholder="Nhập mã đơn hàng..." required>
                        </div>
                    </div>
                    <div class="d-grid">
                        <button type="submit" class="btn btn-primary btn-lg fw-bold">Tra cứu ngay</button>
                    </div>
                </form>
            </div>
        </main>

        <jsp:include page="footer.jsp" />
    </body>
</html>