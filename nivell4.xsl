<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
    <html>
        <head><title>Nivell 4</title></head>
        <body>
            <h2>1. Llibres disponibles</h2>
            <ul>
                <xsl:for-each select="/biblioteca/llibre[@estat='disponible']">
                    <li><xsl:value-of select="titol"/></li>
                </xsl:for-each>
            </ul>

            <h2>2. Preu superior a 12</h2>
            <ul>
                <xsl:for-each select="/biblioteca/llibre[preu &gt; 12]">
                    <li><xsl:value-of select="titol"/> (<xsl:value-of select="preu"/> €)</li>
                </xsl:for-each>
            </ul>

            <h2>3 i 4. Llibre antic i Estat</h2>
            <ul>
                <xsl:for-each select="/biblioteca/llibre">
                    <li>
                        <xsl:value-of select="titol"/>
                        <xsl:if test="any &lt; 1980"> - <strong>Llibre antic</strong></xsl:if>
                        -
                        <xsl:choose>
                            <xsl:when test="@estat = 'disponible'">Disponible</xsl:when>
                            <xsl:otherwise>En préstec</xsl:otherwise>
                        </xsl:choose>
                    </li>
                </xsl:for-each>
            </ul>

            <h2>5. Gènere fantasia o distopia</h2>
            <ul>
                <xsl:for-each select="/biblioteca/llibre[genere='fantasia' or genere='distopia']">
                    <li><xsl:value-of select="titol"/> (<xsl:value-of select="genere"/>)</li>
                </xsl:for-each>
            </ul>
        </body>
    </html>
</xsl:template>
</xsl:stylesheet>
