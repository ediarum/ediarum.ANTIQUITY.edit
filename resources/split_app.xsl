<?xml version="1.0" encoding="UTF-8"?>
<!-- 
Copyright 2019 Berlin-Brandenburg Academy of Sciences and Humanities

This file is part of ediarum.PTA.edit.

-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns="http://www.tei-c.org/ns/1.0"
    xpath-default-namespace="http://www.tei-c.org/ns/1.0" xmlns:tei="http://www.tei-c.org/ns/1.0"
    xmlns:saxon="http://saxon.sf.net/" exclude-result-prefixes="saxon tei xs" version="2.0">
    
    
    <xsl:template match="node() | @*">
        <xsl:copy>
            <xsl:apply-templates select="node() | @*"/>
        </xsl:copy>
    </xsl:template>
    
    
    <xsl:template match="tei:app[@n='splitter']">
        <xsl:variable name="this_id"><xsl:value-of select="./@xml:id"/></xsl:variable>
        <xsl:copy>
            <xsl:copy-of select="@* except @n"/>
            <xsl:attribute name="prev">
                <xsl:text>#</xsl:text><xsl:value-of select="//tei:app[@next and .//tei:note[@type='splitter']][substring-after(./@next, '#')=$this_id]/@xml:id"/>
            </xsl:attribute>
            <xsl:if test="not(//tei:note[@type='splitter']/parent::tei:lem)">
                <xsl:copy select="//tei:note[@type='splitter']/ancestor::tei:app[1]/tei:lem">
                    <xsl:copy-of select="@*"></xsl:copy-of>
                </xsl:copy>
            </xsl:if>
            <xsl:for-each select="//tei:note[@type='splitter']/parent::tei:*" exclude-result-prefixes="#all">
                <xsl:copy>
                    <xsl:copy-of select="@*"/>
                    <xsl:copy-of select="./note[@type='splitter']//node()"/>
                </xsl:copy>
            </xsl:for-each>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="tei:note[@type='splitter']">
        
    </xsl:template>
    
    
    
</xsl:stylesheet>
