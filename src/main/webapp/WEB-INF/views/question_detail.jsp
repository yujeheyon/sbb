<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Question Detail</title>
<%@ include file="header.jsp" %>
    <h3 class="border-bottom py-2"><c:out value="${question.subject}" /></h3>
    <div class="card my-3">
        <div class="card-body">
            <div class="card-text" style="white-space: pre-line;">
                <c:out value="${question.content}" />
            </div>
            <div class="d-flex justify-content-end">
                <div class="badge bg-light text-dark p-2 text-start">
                    <div class="mb-2">
                        <c:if test="${question.author != null}">
                            <c:out value="${question.author.username}" />
                        </c:if>
                    </div>
                    <div>${question.formattedCreateDate}</div>
                </div>
            </div>
        </div>
    </div>
    
    <h5 class="border-bottom my-3 py-2"><c:out value="${fn:length(question.answerList)}" />개의 답변이 있습니다.</h5>
    
    <c:forEach var="answer" items="${question.answerList}">
        <div class="card-body">
            <div class="card-text" style="white-space: pre-line;">
                <c:out value="${answer.content}" />
            </div>
            <div class="d-flex justify-content-end">
                <div class="badge bg-light text-dark p-2 text-start">
                    <div class="mb-2">
                        <c:if test="${question.author != null}">
                            <c:out value="${question.author.username}" />
                        </c:if>
                    </div>
                    <div>${answer.formattedCreateDate}</div>
                </div>
            </div>
        </div>
    </c:forEach>

    <form:form action="${pageContext.request.contextPath}/answer/create/${question.id}" modelAttribute="answerForm" method="post" class="my-3">
        <jsp:include page="form_errors.jsp">
            <jsp:param name="formName" value="answerForm" />
        </jsp:include>
        <sec:authorize access="isAnonymous()">
            <form:textarea path="content" disabled="true" rows="10" cssClass="form-control" />
        </sec:authorize>
        <sec:authorize access="isAuthenticated()">
            <form:textarea path="content" rows="10" cssClass="form-control" />
        </sec:authorize>
        <input class="btn btn-outline-dark" type="submit" value="답변 등록">
    </form:form>
<%@ include file="footer.jsp" %>