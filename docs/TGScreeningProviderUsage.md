# TGScreeningProviderUsage

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**screeningProviderId** | **NSNumber*** | The screening provider integration the usage belongs to | 
**typeId** | **NSNumber*** | The provider type identifier | 
**available** | **NSNumber*** | Whether usage could be read for this provider | 
**provider** | **NSString*** | Guard Dog&#39;s name for the provider: &#x60;clear&#x60; for Risk Insights, &#x60;checkr&#x60; for Checkr | 
**creditsUsed** | **NSNumber*** | Credits consumed in the current contract period | 
**creditsRemaining** | **NSNumber*** | Credits left in the current contract period, null when unlimited | 
**creditsPurchased** | **NSNumber*** | Credits purchased for the current contract period, null when unlimited | 
**creditsStartDate** | **NSString*** | First day of the current contract period | 
**creditsEndDate** | **NSString*** | Last day of the current contract period | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


