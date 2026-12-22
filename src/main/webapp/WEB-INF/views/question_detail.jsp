<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Question Detail</title>
    <%@ include file="header.jsp" %>
<body>
    <%@ include file="navbar.jsp" %>
    <div class="container">
        <div class="text-bg-dark p-3">
            <h3><c:out value="${question.subject}" /></h3>
        </div>
        <p><c:out value="${question.content}" /></p>
        <h5><c:out value="${fn:length(question.answerList)}" />개의 답변이 있습니다.</h5>
        <div>
            <ul>
                <c:forEach var="answer" items="${question.answerList}">
                    <li><c:out value="${answer.content}" /></li>
                </c:forEach>
            </ul>
        </div>
        <form:form action="${pageContext.request.contextPath}/answer/create/${question.id}" modelAttribute="answerForm" method="post" class="my-3">
            <jsp:include page="form_errors.jsp">
                <jsp:param name="formName" value="answerForm" />
            </jsp:include>
            <form:textarea path="content" rows="10" cssClass="form-control" />
            <input class="btn btn-outline-dark" type="submit" value="답변 등록">
        </form:form>
    </div>
</body>
</html>