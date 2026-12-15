<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
    <html>
        <head><title>Nivell 6</title></head>
        <body>
            <h1>Catàleg de la Biblioteca</h1>

            <h2>Llibres</h2>
            <ul>
                <xsl:apply-templates select="/biblioteca/llibre"/>
            </ul>

            <h2>Revistes</h2>
            <ul>
                <xsl:apply-templates select="/biblioteca/revista"/>
            </ul>
        </body>
    </html>
</xsl:template>

<xsl:template match="llibre">
    <li><xsl:value-of select="titol"/></li>
</xsl:template>

<xsl:template match="revista">
    <li><xsl:value-of select="titol"/> (<xsl:value-of select="mes"/> <xsl:value-of select="any"/>)</li>
</xsl:template>
</xsl:stylesheet>
