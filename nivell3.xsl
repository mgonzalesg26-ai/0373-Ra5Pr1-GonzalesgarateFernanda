<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
    <html>
        <head><title>Nivell 3</title></head>
        <body>
            <h2>1. Títols</h2>
            <ul>
                <xsl:for-each select="/biblioteca/llibre">
                    <li><xsl:value-of select="titol"/></li>
                </xsl:for-each>
            </ul>

            <h2>2. Títol - Autor</h2>
            <ul>
                <xsl:for-each select="/biblioteca/llibre">
                    <li><xsl:value-of select="titol"/> - <xsl:value-of select="autor"/></li>
                </xsl:for-each>
            </ul>

            <h2>3 i 4. Taula completa</h2>
            <table border="1">
                <tr>
                    <th>Títol</th>
                    <th>Autor</th>
                    <th>Any</th>
                    <th>Preu</th>
                </tr>
                <xsl:for-each select="/biblioteca/llibre">
                    <tr>
                        <td><xsl:value-of select="titol"/></td>
                        <td><xsl:value-of select="autor"/></td>
                        <td><xsl:value-of select="any"/></td>
                        <td><xsl:value-of select="preu"/></td>
                    </tr>
                </xsl:for-each>
            </table>
        </body>
    </html>
</xsl:template>
</xsl:stylesheet>
