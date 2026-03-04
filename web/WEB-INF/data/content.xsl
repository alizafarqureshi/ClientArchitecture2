<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:param name="id" select="'p1'"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Secure Content</title>
            </head>
            <body>
                <xsl:apply-templates select="content/page[@id=$id]"/>
                <hr/>
                <a href="../logout">Logout</a>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="page">
        <h1><xsl:value-of select="title"/></h1>
        <p><xsl:value-of select="body"/></p>

        <xsl:for-each select="link">
            <a>
                <xsl:attribute name="href">
                    <xsl:text>content?id=</xsl:text>
                    <xsl:value-of select="@target"/>
                </xsl:attribute>
                <xsl:value-of select="@text"/>
            </a>
            <br/>
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>