<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
    <html>
        <head>
            <title>Nivell 7 - Resum</title>
            <style>
                .disponible { color: green; }
                .prestat { color: red; }
            </style>
        </head>
        <body>
            <ul>
                <xsl:for-each select="/biblioteca/llibre">
                    <li class="{@estat}">
                        <xsl:value-of select="titol"/> (<xsl:value-of select="@estat"/>)
                    </li>
                </xsl:for-each>
            </ul>
            <p>Total de llibres: <xsl:value-of select="count(/biblioteca/llibre)"/></p>
            <p>Preu mitjà: <xsl:value-of select="sum(/biblioteca/llibre/preu) div count(/biblioteca/llibre)"/> €</p>
        </body>
    </html>
</xsl:template>
</xsl:stylesheet>
