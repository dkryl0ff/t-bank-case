CREATE TABLE client_block (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    client_id UUID NOT NULL,
    block_type VARCHAR NOT NULL,
    status VARCHAR NOT NULL,
    reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR NOT NULL,
    released_at TIMESTAMP,
    released_by VARCHAR,
    release_reason TEXT,
    expires_at TIMESTAMP
);

CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR NOT NULL,
    action VARCHAR NOT NULL,
    client_id UUID,
    block_id UUID,
    details JSONB
);