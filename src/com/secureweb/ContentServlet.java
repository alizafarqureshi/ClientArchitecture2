package com.secureweb;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import javax.xml.transform.*;
import javax.xml.transform.stream.StreamResult;
import javax.xml.transform.stream.StreamSource;
import java.io.IOException;
import java.net.URL;

@WebServlet("/secure/content")
public class ContentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        if (id == null || id.isBlank()) id = "p1";

        // Get URLs (important so relative DTD path works)
        URL xmlUrl = getServletContext().getResource("/WEB-INF/data/content.xml");
        URL xslUrl = getServletContext().getResource("/WEB-INF/data/content.xsl");

        if (xmlUrl == null || xslUrl == null) {
            response.sendError(500, "XML/XSL not found in /WEB-INF/data/");
            return;
        }

        response.setContentType("text/html;charset=UTF-8");

        try {
            TransformerFactory tf = TransformerFactory.newInstance();
            Transformer transformer = tf.newTransformer(new StreamSource(xslUrl.toString()));
            transformer.setParameter("id", id);

            // StreamSource with systemId so "content.dtd" resolves correctly
            StreamSource xmlSource = new StreamSource(xmlUrl.toString());

            transformer.transform(xmlSource, new StreamResult(response.getWriter()));
        } catch (TransformerException e) {
            throw new ServletException("XSLT transform failed", e);
        }
    }
}