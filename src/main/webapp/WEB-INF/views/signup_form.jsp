<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html >
<head>
    <meta charset="utf-8">
    <title>Signup Form</title>
<%@ include file="header.jsp" %>
    <div class="my-3 border-bottom">
        <h4>회원가입</h4>
    </div>
    <form:form action="${ctx}/user/signup" modelAttribute="userCreateForm" method="post">
        <jsp:include page="form_errors.jsp">
            <jsp:param name="formName" value="userCreateForm" />
        </jsp:include>
        <div class="mb-3">
            <label for="username" class="form-label">사용자 ID</label>
            <form:input path="username" cssClass="form-control" />
        </div>
        <div class="mb-3">
            <label for="password1" class="form-label">비밀번호</label>
            <form:password path="password1" cssClass="form-control"/>
        </div>
        <div class="mb-3">
            <label for="password2" class="form-label">비밀번호 확인</label>
            <form:password path="password2" cssClass="form-control"/>
        </div>
        <div class="mb-3">
            <label for="email" class="form-label">이메일</label>
            <form:input path="email" type="email" cssClass="form-control"/>
        </div>
        <button type="submit" class="btn btn-outline-dark">회원가입</button>
    </form:form>
<%@ include file="footer.jsp" %>