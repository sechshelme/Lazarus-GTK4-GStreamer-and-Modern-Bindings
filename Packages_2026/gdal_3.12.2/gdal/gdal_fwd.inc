

{$IFDEF read_interface}

type
  PGDALMajorObjectH = ^TGDALMajorObjectH;
  TGDALMajorObjectH = pointer;

  PPGDALDatasetH = ^PGDALDatasetH;
  PGDALDatasetH = ^TGDALDatasetH;
  TGDALDatasetH = pointer;

  PGDALRasterBandH = ^TGDALRasterBandH;
  TGDALRasterBandH = pointer;

  PGDALComputedRasterBandH = ^TGDALComputedRasterBandH;
  TGDALComputedRasterBandH = pointer;

  PGDALDriverH = ^TGDALDriverH;
  TGDALDriverH = pointer;

  PGDALColorTableH = ^TGDALColorTableH;
  TGDALColorTableH = pointer;

  PGDALRasterAttributeTableH = ^TGDALRasterAttributeTableH;
  TGDALRasterAttributeTableH = pointer;

  PGDALAsyncReaderH = ^TGDALAsyncReaderH;
  TGDALAsyncReaderH = pointer;

  PGDALRelationshipH = ^TGDALRelationshipH;
  TGDALRelationshipH = pointer;

  PGDALExtendedDataTypeH = ^TGDALExtendedDataTypeH;
  TGDALExtendedDataTypeH = pointer;

  PGDALEDTComponentH = ^TGDALEDTComponentH;
  TGDALEDTComponentH = pointer;

  PGDALGroupH = ^TGDALGroupH;
  TGDALGroupH = pointer;

  PGDALMDArrayH = ^TGDALMDArrayH;
  TGDALMDArrayH = pointer;

  PGDALAttributeH = ^TGDALAttributeH;
  TGDALAttributeH = pointer;

  PGDALDimensionH = ^TGDALDimensionH;
  TGDALDimensionH = pointer;

  PGDALSubdatasetInfoH = ^TGDALSubdatasetInfoH;
  TGDALSubdatasetInfoH = pointer;

  POGRGeometryH = ^TOGRGeometryH;
  TOGRGeometryH = pointer;

  POGRGeomTransformerH = ^TOGRGeomTransformerH;
  TOGRGeomTransformerH = pointer;

  POGRGeomCoordinatePrecisionH = ^TOGRGeomCoordinatePrecisionH;
  TOGRGeomCoordinatePrecisionH = pointer;

  POGRwkbExportOptions = ^TOGRwkbExportOptions;
  TOGRwkbExportOptions = record
  end;

  POGRPreparedGeometryH = ^TOGRPreparedGeometryH;
  TOGRPreparedGeometryH = pointer;

  POGRFieldDefnH = ^TOGRFieldDefnH;
  TOGRFieldDefnH = pointer;

  POGRFeatureDefnH = ^TOGRFeatureDefnH;
  TOGRFeatureDefnH = pointer;

  POGRGeomFieldDefnH = ^TOGRGeomFieldDefnH;
  TOGRGeomFieldDefnH = pointer;

  POGRFieldDomainH = ^TOGRFieldDomainH;
  TOGRFieldDomainH = pointer;

  POGRFeatureH = ^TOGRFeatureH;
  TOGRFeatureH = pointer;

  POGRLayerH = ^TOGRLayerH;
  TOGRLayerH = pointer;

  POGRDataSourceH = ^TOGRDataSourceH;
  TOGRDataSourceH = pointer;

  POGRSFDriverH = ^TOGRSFDriverH;
  TOGRSFDriverH = pointer;

  POGRStyleMgrH = ^TOGRStyleMgrH;
  TOGRStyleMgrH = pointer;

  POGRStyleTableH = ^TOGRStyleTableH;
  TOGRStyleTableH = pointer;

  POGRStyleToolH = ^TOGRStyleToolH;
  TOGRStyleToolH = pointer;

  POGRSpatialReferenceH = ^TOGRSpatialReferenceH;
  TOGRSpatialReferenceH = pointer;

  POGRCoordinateTransformationH = ^TOGRCoordinateTransformationH;
  TOGRCoordinateTransformationH = pointer;

  POGRCoordinateTransformationOptionsH = ^TOGRCoordinateTransformationOptionsH;
  TOGRCoordinateTransformationOptionsH = pointer;

  PGNMNetworkH = ^TGNMNetworkH;
  TGNMNetworkH = pointer;

  PGNMGenericNetworkH = ^TGNMGenericNetworkH;
  TGNMGenericNetworkH = pointer;

  {$ENDIF read_interface}
