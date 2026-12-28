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
                ${commonUtil.markdown(question.content)}
            </div>
            <div class="d-flex justify-content-end">
                <c:if test="${question.modifyDate != null}">
                    <div class="badge bg-light text-dark p-2 text-start mx-3">
                        <div class="mb-2">modified at</div>
                        <div>${question.formattedModifyDate}</div>
                    </div>
                </c:if>
                <div class="badge bg-light text-dark p-2 text-start">
                    <div class="mb-2">
                        <c:if test="${question.author != null}">
                            <c:out value="${question.author.username}" />
                        </c:if>
                    </div>
                    <div>${question.formattedCreateDate}</div>
                </div>
            </div>
            <div class="my-3">
                <a href="javascript:void(0);" class="recommend btn btn-sm btn-outline-secondary" data-uri="${ctx}/question/vote/${question.id}">
                    추천<span class="badge rounded-pill bg-success">${fn:length(question.voter)}</span>
                </a>
                <c:if test="${pageContext.request.userPrincipal != null and question.author != null and pageContext.request.userPrincipal.name == question.author.username}">
                    <a href="${ctx}/question/modify/${question.id}" class="btn btn-outline-dark">수정</a>
                    <a href="javascript:void(0);" data-uri="${ctx}/question/delete/${question.id}" class="btn btn-outline-dark delete">삭제</a>
                </c:if>
            </div>
        </div>
    </div>
    
    <h5 class="border-bottom my-3 py-2"><c:out value="${fn:length(question.answerList)}" />개의 답변이 있습니다.</h5>
    
    <c:forEach var="answer" items="${question.answerList}">
        <a id="answer_${answer.id}"></a>
        <div class="card-body">
            <div class="card-text" style="white-space: pre-line;">
                ${commonUtil.markdown(answer.content)}
            </div>
            <div class="d-flex justify-content-end">
                <c:if test="${answer.modifyDate != null}">
                    <div class="badge bg-light text-dark p-2 text-start mx-3">
                        <div class="mb-2">modified at</div>
                        <div>${answer.formattedModifyDate}</div>
                    </div>
                </c:if>
                <div class="badge bg-light text-dark p-2 text-start">
                    <div class="mb-2">
                        <c:if test="${question.author != null}">
                            <c:out value="${question.author.username}" />
                        </c:if>
                    </div>
                    <div>${answer.formattedCreateDate}</div>
                </div>
            </div>
            <div class="my-3">
                <a href="javascript:void(0);" class="recommend btn btn-sm btn-outline-secondary" data-uri="${ctx}/answer/vote/${answer.id}">
                    추천<span class="badge rounded-pill bg-success">${fn:length(answer.voter)}</span>
                </a>
                <c:if test="${pageContext.request.userPrincipal != null and answer.author != null and pageContext.request.userPrincipal.name == answer.author.username}">
                    <a href="${ctx}/answer/modify/${answer.id}" class="btn btn-outline-dark">수정</a>
                    <a href="javascript:void(0);" data-uri="${ctx}/answer/delete/${answer.id}" class="btn btn-outline-dark delete">삭제</a>
                </c:if>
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
<script type="text/javascript">
    const delete_elements = document.getElementsByClassName("delete");
    Array.from(delete_elements).forEach(function(element)
    {
        element.addEventListener('click', function()
        {
            if(confirm("정말로 삭제하시겠습니까?"))
            {
                location.href = this.dataset.uri;
            };
        });
    });

    const recommend_elements = document.getElementsByClassName("recommend");
    Array.from(recommend_elements).forEach(function(element)
    {
        element.addEventListener('click', function()
        {
           if(confirm("정말로 추천하시겠습니까?")) 
           {
                location.href = this.dataset.uri;
           };
        });
        
    });
</script>
<%@ include file="footer.jsp" %>