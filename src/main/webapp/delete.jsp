<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ucl.ac.uk.model.NoteManager" %>
<%
    String name = request.getParameter("name");
    if (name != null) {
        NoteManager noteManager = NoteManager.getInstance();
        noteManager.deleteNote(name);
    }
    response.sendRedirect("notes.jsp");
%>
