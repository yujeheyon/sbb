<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width-device-width, initial-scale=1.0">
    <title>Question Form</title>
    <%@ include file="header.jsp" %>
</head>
<body>
    <%@ include file="navbar.jsp" %>
    <div class="container">
        <div class="text-bg-dark p-3">
            <h5 class="my-3" border-bottom pb-2>질문 등록</h5>
        </div>
        <form:form modelAttribute="questionForm" method="post">
        <jsp:include page="form_errors.jsp">
            <jsp:param name="formName" value="questionForm" />
        </jsp:include>

            <div class="mb-3">
                <label class="form-label" for="subject">제목</label>
                <input class="form-control" type="text" name="subject" id="subject" value="${questionForm.subject}">
            </div>
            
            <div class="form-floating">
                <label for="content" class="form-label"></label>
                <textarea class="form-control" name="content" id="content" rows="10">${questionForm.content}</textarea>
            </div>
            <input class="btn btn-outline-dark" type="submit" value="저장하기">
        </form:form>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>