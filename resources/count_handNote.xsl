<?xml version="1.0" encoding="UTF-8"?>
<!-- 
Copyright 2019 Berlin-Brandenburg Academy of Sciences and Humanities

This file is part of ediarum.ANTIQUITY.edit.

-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xpath-default-namespace="http://www.tei-c.org/ns/1.0" xmlns:tei="http://www.tei-c.org/ns/1.0"
    xmlns:saxon="http://saxon.sf.net/" exclude-result-prefixes="saxon" version="2.0">
    
    
    
    <xsl:template match="@* | node()">
        <xsl:copy>
            <xsl:apply-templates select="@* | node()"/>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="tei:handDesc">
        <xsl:variable name="count_handNote" select="count(handNote)"/>
        <xsl:copy>
            <!-- füge immer die aktuelle Anzahl an handNote ein -->
            <xsl:attribute name="hands">
                <xsl:value-of select="$count_handNote"/>
            </xsl:attribute>
            <xsl:apply-templates select="node()"/>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="tei:handNote">
        <!-- neue ID: höchste vorhandene Nummer m<n> + 1; andere IDs (z.B. mr für die jüngere Hand) zählen nicht mit -->
        <xsl:variable name="max_number" select="max((0, for $id in parent::tei:handDesc/tei:handNote/@xml:id[matches(., '^m[0-9]+$')] return xs:integer(substring($id, 2))))"/>
        <xsl:variable name="generate_new_ID" select="concat('m', $max_number + 1)"/>
        
        <xsl:copy>
            <xsl:choose>
                <!-- wenn der anegegben Wert vorhanden ist -->
                <xsl:when test="@xml:id = 'need_ID'">
                    <!-- dann füge die neue ID ein -->
                    <xsl:attribute name="xml:id">
                        <xsl:value-of select="$generate_new_ID"/>
                    </xsl:attribute>
                </xsl:when>
                <xsl:otherwise>
                    <!-- ansonsten kopiere den alten Wert -->
                    <xsl:copy-of select="@xml:id"/>
                </xsl:otherwise>
            </xsl:choose>
            <xsl:apply-templates select="node()"/>
        </xsl:copy>
    </xsl:template>
    
</xsl:stylesheet>
