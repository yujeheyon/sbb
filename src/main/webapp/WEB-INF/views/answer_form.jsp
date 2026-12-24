<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Answer Form</title>
<%@ include file="header.jsp" %>
    <div class="text-bg-dark p-3">
        <h5 class="my-3" border-bottom pb-2>답변 수정</h5>
    </div>
    <form:form modelAttribute="answerForm" method="post">
        <jsp:include page="form_errors.jsp">
            <jsp:param name="formName" value="questionForm" />
        </jsp:include>
        <div class="mb-3">
            <label for="content" class="form-label">내용</label>
            <form:textarea path="content" cssClass="form-control" rows="10" />
        </div>
        <input type="submit" value="저장하기" class="btn btn-outline-dark">
    </form:form>
<%@ include file="footer.jsp" %>