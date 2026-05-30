-- Create users table
CREATE TABLE IF NOT EXISTS users (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  phone           VARCHAR(20) UNIQUE NOT NULL,
  name            VARCHAR(100),
  email           VARCHAR(150) UNIQUE,
  role            VARCHAR(20) NOT NULL DEFAULT 'customer' CHECK (role IN ('customer', 'owner', 'admin')),
  profile_photo   TEXT,
  is_verified     BOOLEAN DEFAULT FALSE,
  is_active       BOOLEAN DEFAULT TRUE,
  is_suspended    BOOLEAN DEFAULT FALSE,
  suspend_reason  TEXT,
  fcm_token       TEXT,
  created_at      TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_phone ON users(phone);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_created_at ON users(created_at);

-- Create crane_owner_profiles table
CREATE TABLE IF NOT EXISTS crane_owner_profiles (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id          UUID UNIQUE REFERENCES users(id) ON DELETE CASCADE,
  company_name     VARCHAR(200),
  nid_number       VARCHAR(50),
  trade_license    VARCHAR(100),
  is_verified      BOOLEAN DEFAULT FALSE,
  verification_doc TEXT,
  rating           DECIMAL(3,2) DEFAULT 0.0,
  total_reviews    INT DEFAULT 0,
  created_at       TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at       TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_crane_owner_user_id ON crane_owner_profiles(user_id);
CREATE INDEX idx_crane_owner_verified ON crane_owner_profiles(is_verified);

-- Create cranes table
CREATE TABLE IF NOT EXISTS cranes (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  owner_id         UUID REFERENCES crane_owner_profiles(id) ON DELETE CASCADE,
  title            VARCHAR(200) NOT NULL,
  crane_type       VARCHAR(50) NOT NULL CHECK (crane_type IN ('mobile_crane', 'tower_crane', 'crawler_crane', 'hydraulic_crane', 'rough_terrain_crane', 'truck_mounted_crane', 'other')),
  capacity_tons    DECIMAL(10,2) NOT NULL,
  boom_length_m    DECIMAL(10,2),
  hourly_rate      DECIMAL(12,2),
  daily_rate       DECIMAL(12,2) NOT NULL,
  minimum_hours    INT DEFAULT 8,
  description      TEXT,
  features         TEXT[],
  city             VARCHAR(100) NOT NULL,
  area             VARCHAR(150),
  latitude         DECIMAL(10,8),
  longitude        DECIMAL(11,8),
  is_available     BOOLEAN DEFAULT TRUE,
  is_active        BOOLEAN DEFAULT TRUE,
  is_approved      BOOLEAN DEFAULT FALSE,
  approval_notes   TEXT,
  view_count       INT DEFAULT 0,
  created_at       TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at       TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_cranes_owner_id ON cranes(owner_id);
CREATE INDEX idx_cranes_city ON cranes(city);
CREATE INDEX idx_cranes_type ON cranes(crane_type);
CREATE INDEX idx_cranes_approved ON cranes(is_approved);
CREATE INDEX idx_cranes_active ON cranes(is_active);

-- Create crane_images table
CREATE TABLE IF NOT EXISTS crane_images (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  crane_id    UUID REFERENCES cranes(id) ON DELETE CASCADE,
  image_url   TEXT NOT NULL,
  is_primary  BOOLEAN DEFAULT FALSE,
  sort_order  INT DEFAULT 0,
  created_at  TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_crane_images_crane_id ON crane_images(crane_id);

-- Create bookings table
CREATE TABLE IF NOT EXISTS bookings (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  crane_id         UUID REFERENCES cranes(id),
  customer_id      UUID REFERENCES users(id),
  owner_id         UUID REFERENCES crane_owner_profiles(id),
  booking_ref      VARCHAR(20) UNIQUE NOT NULL,
  start_date       DATE NOT NULL,
  end_date         DATE NOT NULL,
  start_time       TIME,
  estimated_hours  INT,
  job_location     TEXT NOT NULL,
  job_description  TEXT,
  job_latitude     DECIMAL(10,8),
  job_longitude    DECIMAL(11,8),
  quoted_rate      DECIMAL(12,2),
  total_amount     DECIMAL(14,2),
  status           VARCHAR(50) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'accepted', 'rejected', 'in_progress', 'completed', 'cancelled')),
  reject_reason    TEXT,
  customer_notes   TEXT,
  owner_notes      TEXT,
  payment_status   VARCHAR(20) DEFAULT 'unpaid' CHECK (payment_status IN ('unpaid', 'partial', 'paid')),
  created_at       TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at       TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_bookings_crane_id ON bookings(crane_id);
CREATE INDEX idx_bookings_customer_id ON bookings(customer_id);
CREATE INDEX idx_bookings_owner_id ON bookings(owner_id);
CREATE INDEX idx_bookings_status ON bookings(status);
CREATE INDEX idx_bookings_created_at ON bookings(created_at);

-- Create booking_status_history table
CREATE TABLE IF NOT EXISTS booking_status_history (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_id  UUID REFERENCES bookings(id) ON DELETE CASCADE,
  status      VARCHAR(50) NOT NULL,
  changed_by  UUID REFERENCES users(id),
  notes       TEXT,
  created_at  TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_booking_status_history_booking_id ON booking_status_history(booking_id);

-- Create notifications table
CREATE TABLE IF NOT EXISTS notifications (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id     UUID REFERENCES users(id) ON DELETE CASCADE,
  title       VARCHAR(200) NOT NULL,
  body        TEXT NOT NULL,
  type        VARCHAR(50),
  reference_id UUID,
  is_read     BOOLEAN DEFAULT FALSE,
  created_at  TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_created_at ON notifications(created_at);

-- Create otp_verifications table
CREATE TABLE IF NOT EXISTS otp_verifications (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  phone       VARCHAR(20) NOT NULL,
  otp_code    VARCHAR(6) NOT NULL,
  expires_at  TIMESTAMP WITH TIME ZONE NOT NULL,
  is_used     BOOLEAN DEFAULT FALSE,
  created_at  TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_otp_phone ON otp_verifications(phone);
CREATE INDEX idx_otp_expires ON otp_verifications(expires_at);

-- Create reviews table (for future use)
CREATE TABLE IF NOT EXISTS reviews (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_id   UUID REFERENCES bookings(id),
  reviewer_id  UUID REFERENCES users(id),
  crane_id     UUID REFERENCES cranes(id),
  owner_id     UUID REFERENCES crane_owner_profiles(id),
  rating       INT CHECK (rating BETWEEN 1 AND 5),
  comment      TEXT,
  created_at   TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_reviews_reviewer_id ON reviews(reviewer_id);
CREATE INDEX idx_reviews_crane_id ON reviews(crane_id);
