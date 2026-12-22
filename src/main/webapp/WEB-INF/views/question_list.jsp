<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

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
                    <th>작성일시</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="question" items="${paging.content}" varStatus="loop">
                    <tr>
                        <td>${loop.count}</td>
                        <td>
                            <a href="${ctx}/question/detail/${question.id}">
                                <c:out value="${question.subject}" />
                            </a>
                        </td>
                        <td>${question.formattedCreateDate}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <a href="${ctx}/question/create" class="btn btn-outline-dark">질문 등록하기</a>
    </div>
</body>
</html>