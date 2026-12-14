package org.communityapp.config;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import javax.sql.DataSource;
import org.communityapp.db.FailFastDataSource;

/**
 * Builds the one connection pool the application uses.
 */
public final class DataSourceFactory {

    private static final int MAXIMUM_POOL_SIZE = 10;
    private static final int MINIMUM_IDLE = 2;
    private static final long CONNECTION_TIMEOUT_MS = 1_000;

    private DataSourceFactory() {
    }

    public static HikariDataSource create(AppConfig config) {
        HikariConfig pool = new HikariConfig();
        pool.setPoolName("saveourworld");
        pool.setJdbcUrl(config.dbUrl());
        pool.setUsername(config.dbUser());
        pool.setPassword(config.dbPassword());
        pool.setMaximumPoolSize(MAXIMUM_POOL_SIZE);
        pool.setMinimumIdle(MINIMUM_IDLE);
        pool.setConnectionTimeout(CONNECTION_TIMEOUT_MS);
        // Start even when MySQL is down; /healthz reports the failure instead of a dead context.
        pool.setInitializationFailTimeout(-1);
        return new HikariDataSource(pool);
    }

    /**
     * Wraps the pool so a failed connection attempt short-circuits the next few
     * requests instead of making each page wait for the full pool timeout.
     */
    public static DataSource failFast(DataSource pool) {
        return new FailFastDataSource(pool);
    }
}
