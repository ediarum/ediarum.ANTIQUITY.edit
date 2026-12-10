<?xml version="1.0" encoding="UTF-8"?>
<!-- 
Copyright 2019 Berlin-Brandenburg Academy of Sciences and Humanities

This file is part of ediarum.ANTIQUITY.edit.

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
            <xsl:for-each select="//tei:note[@type='splitter']/parent::tei:*">
                <xsl:copy>
                    <xsl:copy-of select="@*"/>
                    <xsl:copy-of select="./note[@type='splitter']//node()"/>
                </xsl:copy>
            </xsl:for-each>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="tei:quote[@n='splitter']">
        <xsl:variable name="this_id"><xsl:value-of select="./@xml:id"/></xsl:variable>
        <xsl:copy>
            <xsl:copy-of select="@* except @n"/>
            <xsl:attribute name="prev">
                <xsl:text>#</xsl:text><xsl:value-of select="//tei:quote[@next and .//tei:note[@type='splitter']][substring-after(./@next, '#')=$this_id]/@xml:id"/>
            </xsl:attribute>
            <!-- Not sure if necessary for quote -->
            <!-- <xsl:if test="not(//tei:note[@type='splitter']/parent::tei:lem)">
                <xsl:copy select="//tei:note[@type='splitter']/ancestor::tei:app[1]/tei:lem">
                    <xsl:copy-of select="@*"></xsl:copy-of>
                </xsl:copy>
            </xsl:if>-->
            <xsl:choose>
                <xsl:when test="not(//tei:note[@type='splitter'][parent::tei:quote])">
                    <xsl:for-each select="//tei:note[@type='splitter']/parent::tei:*">
                        <xsl:choose>
                            <xsl:when test="./parent::tei:app">
                                <xsl:copy select="./ancestor::tei:app[1]">
                                    <xsl:copy-of select="@*"></xsl:copy-of>                                    
                                        <xsl:copy-of select="@*"/>
                                       <lem>
                                        <xsl:copy-of select="//note[@type='splitter']//node()"/>
                                       </lem>
                                </xsl:copy>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:copy>
                                    <xsl:copy-of select="@*"/>
                                    <xsl:copy-of select="./note[@type='splitter']//node()"/>
                                </xsl:copy>
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:copy-of select="//note[@type='splitter']//node()"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="tei:seg[@n='splitter']">
        <xsl:variable name="this_id"><xsl:value-of select="./@xml:id"/></xsl:variable>
        <xsl:copy>
            <xsl:copy-of select="@* except @n"/>
            <xsl:attribute name="prev">
                <xsl:text>#</xsl:text><xsl:value-of select="//tei:seg[@next and .//tei:note[@type='splitter']][substring-after(./@next, '#')=$this_id]/@xml:id"/>
            </xsl:attribute>
            <!-- Not sure if necessary for quote -->
            <!-- <xsl:if test="not(//tei:note[@type='splitter']/parent::tei:lem)">
                <xsl:copy select="//tei:note[@type='splitter']/ancestor::tei:app[1]/tei:lem">
                    <xsl:copy-of select="@*"></xsl:copy-of>
                </xsl:copy>
            </xsl:if>-->
            <xsl:choose>
                <xsl:when test="not(//tei:note[@type='splitter'][parent::tei:seg])">
                    <xsl:for-each select="//tei:note[@type='splitter']/parent::tei:*">
                        <xsl:choose>
                            <xsl:when test="./parent::tei:app">
                                <xsl:copy select="./ancestor::tei:app[1]">
                                    <xsl:copy-of select="@*"></xsl:copy-of>                                    
                                    <xsl:copy-of select="@*"/>
                                    <lem>
                                        <xsl:copy-of select="//note[@type='splitter']//node()"/>
                                    </lem>
                                </xsl:copy>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:copy>
                                    <xsl:copy-of select="@*"/>
                                    <xsl:copy-of select="./note[@type='splitter']//node()"/>
                                </xsl:copy>
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:copy-of select="//note[@type='splitter']//node()"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="tei:note[@type='splitter']">
        
    </xsl:template>
    
    
    
</xsl:stylesheet>
