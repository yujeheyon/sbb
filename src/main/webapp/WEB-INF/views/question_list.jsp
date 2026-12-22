<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="utf-8">
    <title>Question List</title>
    <%@ include file="header.jsp" %>
</head>
<body>
    <%@ include file="navbar.jsp" %>
    <div class="container">
        <table class="table">
            <thead class="table-dark">
                <tr>
                    <th>번호</th>
                    <th>제목</th>
                    <th>내용</th>
                    <th>작성일시</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="question" items="${questionList}">
                    <tr>
                        <td>${question.id}</td>
                        <td>
                            <a href="<c:url value='/question/detail/${question.id}' />">
                                ${question.subject}
                            </a>
                        </td>
                        <td>${question.content}</td>
                        <td>${question.createDate}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <a href="${pageContext.request.contextPath}/question/create" class="btn btn-outline-dark">질문 등록하기</a>
    </div>
</body>
</html>