package com.dteam.pigeon.service.util;

//@Service
//@Scope(ConfigurableBeanFactory.SCOPE_SINGLETON)
public class CodelistImporter {

    /*@Autowired
    private MunicipalityRepository municipalityRepository;

    @Autowired
    private PlaceRepository placeRepository;

    @PostConstruct
    public void init() throws IOException {
        File excelFile = new File("/Users/pavle/Downloads/spisak_naselja_cg.xlsx");
        FileInputStream fis = new FileInputStream(excelFile);

        // we create an XSSF Workbook object for our XLSX Excel File
        XSSFWorkbook workbook = new XSSFWorkbook(fis);
        Iterator<Sheet> sheetIt = workbook.sheetIterator();

        Map<String, Municipality> municipalityMap = new HashMap<>();
        Map<String, List<Place>> places = new HashMap<>();

        while (sheetIt.hasNext()) {
            XSSFSheet sheet = (XSSFSheet) sheetIt.next();

            // we iterate on rows
            Iterator<Row> rowIt = sheet.iterator();

            while (rowIt.hasNext()) {
                Row row = rowIt.next();

                String placeCode = Integer.valueOf((int)row.getCell(0).getNumericCellValue()).toString();
                String placeName = row.getCell(1).getStringCellValue();

                String municipalityCode = Integer.valueOf((int)row.getCell(2).getNumericCellValue()).toString();
                String municipalityName = row.getCell(3).getStringCellValue();

                if (!municipalityMap.containsKey(municipalityCode)) {
                    Municipality newMunicipality = new Municipality();
                    newMunicipality.setCode(municipalityCode);
                    newMunicipality.setName(municipalityName);
                    newMunicipality = municipalityRepository.save(newMunicipality);
                    municipalityMap.put(newMunicipality.getCode(), newMunicipality);
                }

                Municipality municipality = municipalityMap.get(municipalityCode);
                Place place = new Place();
                place.setCode(placeCode);
                place.setName(placeName);
                place.setMunicipality(municipality);
                placeRepository.save(place);
            }
        }

        workbook.close();
        fis.close();
    }*/

}
