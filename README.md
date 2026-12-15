# ediarum.ANTIQUITY.edit

Version: 1.0.0

© 2020-2026 by Berlin-Brandenburg Academy of Sciences and Humanities

Part of ediarum (https://www.ediarum.org, ediarum@bbaw.de)

Developed by TELOTA (https://www.bbaw.de/telota, telota@bbaw.de), a DH working group of the Berlin-Brandenburg Academy of Sciences and Humanities.

Ediarum Core Team:

* Martin Fechner
* Lou Klappenbach
* Jan Wierzoch

Developer of ediarum.ANTIQUITY.edit:

* Johannes Ioannu
* Steven Sobkowski
* Lena-Luise Stahn

Former Developers/Contributors:

* Nadine Arndt
* Ursula Kundert
* Elke Zinsmeister

Contributors:

* Martina Gödel
* Annette von Stockhausen

## Cite this software

If you use this software, please cite it using the metadata in the file CITATION.CFF (for more information about CFF see https://citation-file-format.github.io/).

## What does it do?

ediarum.ANTIQUITY.edit is an oXygen framework designed for the Author mode of the oXygen XML-Editor (http://www.oxygenxml.com). It is optimized for oXygen XML version 27.1. With the help of ediarum.ANTIQUITY.edit, scholars can create and edit TEI-XML based transcriptions of historical documents. It has been tailored to the requirements of editing texts from antiquity, late antiquity and the Byzantine period. The data model is defined in [ediarum.ANTIQUITY.data-model](https://github.com/ediarum/ediarum.ANTIQUITY.data-model). It was originally derived from the Patristic Text Archive (PTA) schema and has since been generalized for use across projects.

## What's brand new in 1.0.0

* English user interface (the TEI data written by the framework stays German, see [Known limitations](#known-limitations))
* Schema: revised RNG of ediarum.ANTIQUITY.data-model 1.0.0, incl. embedded Schematron rules
* eScriptorium import (toolbar "Editionsfeatures"), based on the revised ediarum.JAR 3.3.1-91
* New view "Metadatenansicht" to edit the encodingDesc
* Revised file templates and header actions (persons, revision history, approval)
* Revised special characters and symbols; Syriac font Estrangelo Edessa
* Reorganised menus and toolbars, new keyboard shortcuts (see the shortcut overview PDF)
* Many new actions and revisions of existing ones (e.g. variant apparatus, quotes, hands, register and header actions); see the git history for details

## Components

The oXygen framework ediarum.ANTIQUITY.edit comes as a ZIP archive containing the following 
components: 

* framework file (.framework) for oXygen XML Author
* two JAVA files ediarum.jar and tei.jar
* Cascading Stylesheets
* icons for the toolbar
* resources, i.e. XSLT-Stylesheets
* XML file templates
* translations of the user interface (i18n/translation.xml, German and English)
* keyboard shortcut overview (PDF)

## Documentation and installation

See the manual in the [ediarum.ANTIQUITY.data-model documentation](https://www.ediarum.org/docs/ediarum.ANTIQUITY.data-model/) (German; it still describes version 0.9.0 and will be updated).

Install the framework as an oXygen add-on or copy it into an oXygen frameworks folder. Projects are meant to keep a copy of a released version and extend it with their own framework extension (.exf) instead of changing the framework itself.

Information for developers: [https://www.ediarum.org/docs/set-up/](https://www.ediarum.org/docs/set-up/), especially the [Basic-Setup](https://www.ediarum.org/docs/set-up/DE/topics/setup/basis-setup.html) (de).

Further information: https://www.ediarum.org.

## eScriptorium import

The toolbar "Editionsfeatures" imports transcriptions from an eScriptorium instance. The instance URL, the API token and the post-processing script are set in the import dialog and stored in the oXygen preferences, not in the framework. The optional post-processing script is project-specific; ediarum.ANTIQUITY.edit does not ship one.

## Known limitations

* The user interface is available in German and English, but the TEI data the framework writes (selection values, default values, templates) stays German.
* The English user interface was machine-translated from German with the ediarum translation helper, a Python tool, using the language model Qwen (hosted by the TELOTA KI Lab at the BBAW), and partly reviewed. Errors in wording are possible; the German texts are authoritative.
* The manual is currently only available in German and describes version 0.9.0.
* The action `ANT_add_@cause` is not used in the framework itself; it is offered for project extensions.

## License

ediarum.ANTIQUITY.edit is free software: you can redistribute it and/or modify 
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

ediarum.ANTIQUITY.edit is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with ediarum.ANTIQUITY.edit.  If not, see <http://www.gnu.org/licenses/>.


## Third party licences

ediarum.ANTIQUITY.edit includes and makes use of software from third parties, which are 
licensed separately. 

### RNG schema

The bundled RNG schema `schemata/ediarum.ANTIQUITY.rng` is generated from ediarum.ANTIQUITY.data-model and is licensed under CC-BY-SA-4.0 (https://creativecommons.org/licenses/by-sa/4.0/).

### tei.jar

The oXygen framework ediarum.ANTIQUITY.edit makes partly use of the oXygen TEI P5-Framework 
(all files with copyright statement of Syncro Soft SRL and the file tei.jar), which 
is distributed under the New BSD License (http://opensource.org/licenses/BSD-3-Clause):

Copyright 2011 Syncro Soft SRL, Romania. All rights reserved.

Redistribution and use in source and binary forms, with or without modification, are
permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice, this list of conditions and the following disclaimer in the documentation and/or other materials provided with the distribution.

THIS SOFTWARE IS PROVIDED BY Syncro Soft SRL ''AS IS'' AND ANY EXPRESS OR IMPLIED
WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL Syncro Soft SRL OR
CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON
ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING
NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF
ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

The views and conclusions contained in the software and documentation are those of the
authors and should not be interpreted as representing official policies, either expressed
or implied, of Syncro Soft SRL.

THIRD-PARTY LIBRARIES
The following libraries are redistributed in this package, and subject to their respective licenses.

Name: Text Encoding Initiative (TEI) Consortium materials
Link: http://www.tei-c.org/Guidelines/access.xml
License: Dual-licensed: Creative Commons Attribution-ShareAlike 3.0 Unported License or BSD 2-Clause license.

### Fonts

ediarum.ANTIQUITY.edit contains the fonts BRILL, IFAOGrec and Estrangelo Edessa (SyrCOM). You'll find their respective licences in the font directory.
