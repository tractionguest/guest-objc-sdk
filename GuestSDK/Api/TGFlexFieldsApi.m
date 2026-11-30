#import "TGFlexFieldsApi.h"
#import "TGQueryParamCollection.h"
#import "TGApiClient.h"
#import "TGErrorsList.h"
#import "TGPaginatedFlexFieldsList.h"


@interface TGFlexFieldsApi ()

@property (nonatomic, strong, readwrite) NSMutableDictionary *mutableDefaultHeaders;

@end

@implementation TGFlexFieldsApi

NSString* kTGFlexFieldsApiErrorDomain = @"TGFlexFieldsApiErrorDomain";
NSInteger kTGFlexFieldsApiMissingParamErrorCode = 234513;

@synthesize apiClient = _apiClient;

#pragma mark - Initialize methods

- (instancetype) init {
    return [self initWithApiClient:[TGApiClient sharedClient]];
}


-(instancetype) initWithApiClient:(TGApiClient *)apiClient {
    self = [super init];
    if (self) {
        _apiClient = apiClient;
        _mutableDefaultHeaders = [NSMutableDictionary dictionary];
    }
    return self;
}

#pragma mark -

-(NSString*) defaultHeaderForKey:(NSString*)key {
    return self.mutableDefaultHeaders[key];
}

-(void) setDefaultHeaderValue:(NSString*) value forKey:(NSString*)key {
    [self.mutableDefaultHeaders setValue:value forKey:key];
}

-(NSDictionary *)defaultHeaders {
    return self.mutableDefaultHeaders;
}

#pragma mark - Api Methods

///
/// Get flex fields
/// Gets a list of [FlexField] entities, ordered by `sequence`. Empty unless the account has custom fields enabled and the user is an admin or may create invites. For a location's invite form, filter with `flex_entity_types=DeviceConfiguration` and `flex_entity_ids=<location id>`.
///  @param flexEntityTypes Comma-separated entity types to filter by: `DeviceConfiguration` (a location's invite form) or `ActivityPreference`. (optional)
///
///  @param flexEntityIds Comma-separated IDs of the entities to filter by. (optional)
///
///  @param limit Limits the results to a specified number, defaults to 50 (optional, default to @50)
///
///  @param offset Offsets the results to a specified number, defaults to 0 (optional, default to @0)
///
///  @returns TGPaginatedFlexFieldsList*
///
-(NSURLSessionTask*) getFlexFieldsWithFlexEntityTypes: (NSString*) flexEntityTypes
    flexEntityIds: (NSString*) flexEntityIds
    limit: (NSNumber*) limit
    offset: (NSNumber*) offset
    completionHandler: (void (^)(TGPaginatedFlexFieldsList* output, NSError* error)) handler {
    NSMutableString* resourcePath = [NSMutableString stringWithFormat:@"/flex_fields"];

    NSMutableDictionary *pathParams = [[NSMutableDictionary alloc] init];

    NSMutableDictionary* queryParams = [[NSMutableDictionary alloc] init];
    if (flexEntityTypes != nil) {
        queryParams[@"flex_entity_types"] = flexEntityTypes;
    }
    if (flexEntityIds != nil) {
        queryParams[@"flex_entity_ids"] = flexEntityIds;
    }
    if (limit != nil) {
        queryParams[@"limit"] = limit;
    }
    if (offset != nil) {
        queryParams[@"offset"] = offset;
    }
    NSMutableDictionary* headerParams = [NSMutableDictionary dictionaryWithDictionary:self.apiClient.configuration.defaultHeaders];
    [headerParams addEntriesFromDictionary:self.defaultHeaders];
    // HTTP header `Accept`
    NSString *acceptHeader = [self.apiClient.sanitizer selectHeaderAccept:@[@"application/json"]];
    if(acceptHeader.length > 0) {
        headerParams[@"Accept"] = acceptHeader;
    }

    // response content type
    NSString *responseContentType = [[acceptHeader componentsSeparatedByString:@", "] firstObject] ?: @"";

    // request content type
    NSString *requestContentType = [self.apiClient.sanitizer selectHeaderContentType:@[]];

    // Authentication setting
    NSArray *authSettings = @[@"TractionGuestAuth"];

    id bodyParam = nil;
    NSMutableDictionary *formParams = [[NSMutableDictionary alloc] init];
    NSMutableDictionary *localVarFiles = [[NSMutableDictionary alloc] init];

    return [self.apiClient requestWithPath: resourcePath
                                    method: @"GET"
                                pathParams: pathParams
                               queryParams: queryParams
                                formParams: formParams
                                     files: localVarFiles
                                      body: bodyParam
                              headerParams: headerParams
                              authSettings: authSettings
                        requestContentType: requestContentType
                       responseContentType: responseContentType
                              responseType: @"TGPaginatedFlexFieldsList*"
                           completionBlock: ^(id data, NSError *error) {
                                if(handler) {
                                    handler((TGPaginatedFlexFieldsList*)data, error);
                                }
                            }];
}



@end
