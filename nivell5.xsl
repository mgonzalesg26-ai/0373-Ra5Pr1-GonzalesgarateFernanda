<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
    <html>
        <head><title>Nivell 5</title></head>
        <body>
            <h2>1 i 4. Taula ordenada per any</h2>
            <table border="1">
                <tr><th>Títol</th><th>Autor</th><th>Any</th></tr>
                <xsl:for-each select="/biblioteca/llibre">
                    <xsl:sort select="any" data-type="number"/>
                    <tr>
                        <td><xsl:value-of select="titol"/></td>
                        <td><xsl:value-of select="autor"/></td>
                        <td><xsl:value-of select="any"/></td>
                    </tr>
                </xsl:for-each>
            </table>

            <h2>2. Ordenats per títol alfabèticament</h2>
            <ul>
                <xsl:for-each select="/biblioteca/llibre">
                    <xsl:sort select="titol" data-type="text" order="ascending"/>
                    <li><xsl:value-of select="titol"/></li>
                </xsl:for-each>
            </ul>

            <h2>3. Ordenats per preu (més car a més barat)</h2>
            <ul>
                <xsl:for-each select="/biblioteca/llibre">
                    <xsl:sort select="preu" data-type="number" order="descending"/>
                    <li><xsl:value-of select="titol"/> - <xsl:value-of select="preu"/> €</li>
                </xsl:for-each>
            </ul>

            <h2>5. Disponibles ordenats per títol</h2>
            <ul>
                <xsl:for-each select="/biblioteca/llibre[@estat='disponible']">
                    <xsl:sort select="titol"/>
                    <li><xsl:value-of select="titol"/></li>
                </xsl:for-each>
            </ul>
        </body>
    </html>
</xsl:template>
</xsl:stylesheet>
