import pdfplumber
import json

pdf_path = "data/nomencladores/Anexo-01.2024-NBU-2012-2016-final.pdf"

try:
    with pdfplumber.open(pdf_path) as pdf:
        page = pdf.pages[2] # 3rd page
        tables = page.extract_tables()
        if tables:
            print("Row 0 (Header?):")
            print(tables[0][0])
            print("Row 1 (Data):")
            print(tables[0][1])
            print("Row 2 (Data):")
            print(tables[0][2])
            print("Row 3 (Data):")
            print(tables[0][3])
except Exception as e:
    print(f"Error parsing PDF: {e}")
