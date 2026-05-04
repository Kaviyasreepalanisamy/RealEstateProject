public with sharing class PropertyManagementController {

    @AuraEnabled(cacheable=true)
    public static List<Map<String, Object>> getProperties() {

        System.debug('new change'); // ✅ ADD HERE

        List<Property_Management__c> properties = [
            SELECT Id, Name, City__c, Status__c, Rent__c, Description__c, Image__c
            FROM Property_Management__c
            ORDER BY CreatedDate DESC
        ];

        List<Map<String, Object>> result = new List<Map<String, Object>>();

        for (Property_Management__c prop : properties) {

            Map<String, Object> propMap = new Map<String, Object>{
                'Id' => prop.Id,
                'Name' => prop.Name,
                'City' => prop.City__c,
                'Status' => prop.Status__c,
                'Rent' => prop.Rent__c,
                'Description' => prop.Description__c,
                'imageUrl' => extractImageUrl(prop.Image__c)
            };

            result.add(propMap);
        }

        return result;
    }

    private static String extractImageUrl(String richText) {
        if (String.isBlank(richText)) return null;

        Pattern imgPattern = Pattern.compile('(?i)<img[^>]+src=[\'\"]([^\'\"]+)[\'\"]');
        Matcher matcher = imgPattern.matcher(richText);

        if (matcher.find()) {
            return decodeHtmlEntities(matcher.group(1));
        }

        return null;
    }

    private static String decodeHtmlEntities(String value) {
        if (value == null) return null;
        return value
            .replace('&amp;', '&')
            .replace('&quot;', '"')
            .replace('&#39;', '\'')
            .replace('&lt;', '<')
            .replace('&gt;', '>');
    }
}