CREATE TABLE property (
    id           BIGINT        NOT NULL AUTO_INCREMENT,
    title        VARCHAR(100)  NOT NULL,
    description  VARCHAR(2000) NOT NULL,
    location     VARCHAR(100)  NOT NULL,
    price        DECIMAL(15,2) NOT NULL,
    area_sqft    INT           NOT NULL,
    bedrooms     INT           NULL,
    type         VARCHAR(20)   NOT NULL,
    status       VARCHAR(20)   NOT NULL,
    created_at   DATETIME(6)   NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at   DATETIME(6)   NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),

    PRIMARY KEY (id),
    CONSTRAINT chk_property_price    CHECK (price > 0),
    CONSTRAINT chk_property_area     CHECK (area_sqft > 0),
    CONSTRAINT chk_property_bedrooms CHECK (bedrooms IS NULL OR bedrooms >= 0),
    CONSTRAINT chk_property_type     CHECK (type IN ('RESIDENTIAL', 'COMMERCIAL')),
    CONSTRAINT chk_property_status   CHECK (status IN ('AVAILABLE', 'SOLD'))
);

CREATE INDEX idx_property_location ON property (location);
CREATE INDEX idx_property_type_status ON property (type, status);
CREATE INDEX idx_property_price ON property (price);