<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    exclude-result-prefixes="xs math"
    version="3.0">
   
    <xsl:template match="/">
        <html>
            <head>
                <title>Relevé Bancaire</title>
            </head>
            <body>
                <h2>Relevé Bancaire</h2>
                <p><strong>RIB :</strong> <xsl:value-of select="releve/@RIB"/></p>
                <p><strong>Date de relevé :</strong> <xsl:value-of select="releve/dateReleve"/></p>
                <p><strong>Solde :</strong> <xsl:value-of select="releve/solde"/></p>
                
                <table border="1" cellpadding="5">
                    <tr>
                        <th>Date</th>
                        <th>Description</th>
                        <th>Type</th>
                        <th>Montant</th>
                    </tr>
                    
                    <xsl:for-each select="releve/operations/operation">
                        <tr>
                            <td><xsl:value-of select="@date"/></td>
                            <td><xsl:value-of select="@description"/></td>
                            <td><xsl:value-of select="@type"/></td>
                            <td><xsl:value-of select="@montant"/></td>
                        </tr>
                    </xsl:for-each>
                   
                    <tr>
                        <td colspan="3"><strong>Total Débit</strong></td>
                        <td>
                            <xsl:value-of select="sum(releve/operations/operation[@type='DEBIT']/@montant)"/>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3"><strong>Total Crédit</strong></td>
                        <td>
                            <xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/>
                        </td>
                    </tr>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>