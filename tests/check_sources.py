"""Başlangıç paketindeki üç ST nesnesini PLCopen XML kopyalarıyla karşılaştırır."""

from pathlib import Path
import unittest
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[1]
NS = {"p": "http://www.plcopen.org/xml/tc6_0200", "h": "http://www.w3.org/1999/xhtml"}


class PreviewSources(unittest.TestCase):
    def test_plcopen_matches_st(self):
        xml = (ROOT / "codesys/CncPreview.xml").read_text(encoding="utf-8")
        self.assertNotIn("<!DOCTYPE", xml)
        self.assertNotIn("<!ENTITY", xml)
        root = ET.fromstring(xml)
        pous = root.findall("p:types/p:pous/p:pou", NS)
        sources = {
            "FB_CncPreview": "plc/pous/FB_CncPreview.st",
            "PLC_PRG": "plc/pous/PLC_PRG.st",
            "PRG_TestCncPreview": "tests/PRG_TestCncPreview.st",
        }
        self.assertCountEqual([p.attrib["name"] for p in pous], sources.keys())
        for pou in pous:
            name = pou.attrib["name"]
            with self.subTest(pou=name):
                source = (ROOT / sources[name]).read_text(encoding="utf-8")
                kind = {"program": "PROGRAM", "functionBlock": "FUNCTION_BLOCK"}[
                    pou.attrib["pouType"]
                ]
                lines = [f"{kind} {name}"]
                for group in pou.find("p:interface", NS):
                    lines.append({
                        "inputVars": "VAR_INPUT",
                        "outputVars": "VAR_OUTPUT",
                        "localVars": "VAR",
                    }[group.tag.split("}")[-1]])
                    for var in group.findall("p:variable", NS):
                        data_type = var.find("p:type/*", NS)
                        type_name = data_type.attrib.get("name", data_type.tag.split("}")[-1])
                        lines.append(f"{var.attrib['name']} : {type_name};")
                    lines.append("END_VAR")
                body = pou.findtext("p:body/p:ST/h:xhtml", namespaces=NS)
                lines.extend(body.strip().splitlines())
                lines.append(f"END_{kind}")
                self.assertEqual(
                    [line.strip() for line in source.splitlines() if line.strip()],
                    [line.strip() for line in lines if line.strip()],
                )


if __name__ == "__main__":
    unittest.main()
