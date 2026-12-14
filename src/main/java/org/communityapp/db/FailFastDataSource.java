package org.communityapp.db;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.SQLFeatureNotSupportedException;
import java.sql.SQLTransientConnectionException;
import java.util.concurrent.atomic.AtomicLong;
import java.util.logging.Logger;
import javax.sql.DataSource;

/**
 * Skips pool acquisition for a short window after a failure, so a database
 * outage becomes fast degraded pages instead of one timeout per request.
 */
public final class FailFastDataSource implements DataSource {

    private static final long RETRY_AFTER_NANOS = 10_000_000_000L;

    private final DataSource delegate;
    private final AtomicLong blockedUntil = new AtomicLong();

    public FailFastDataSource(DataSource delegate) {
        this.delegate = delegate;
    }

    @Override
    public Connection getConnection() throws SQLException {
        return acquire(false, null, null);
    }

    @Override
    public Connection getConnection(String username, String password) throws SQLException {
        return acquire(true, username, password);
    }

    private Connection acquire(boolean credentials, String username, String password) throws SQLException {
        long until = blockedUntil.get();
        if (until != 0 && System.nanoTime() - until < 0) {
            throw new SQLTransientConnectionException("database temporarily unavailable", "08001");
        }
        try {
            Connection connection = credentials
                    ? delegate.getConnection(username, password)
                    : delegate.getConnection();
            blockedUntil.set(0);
            return connection;
        } catch (SQLException e) {
            blockedUntil.set(System.nanoTime() + RETRY_AFTER_NANOS);
            throw e;
        }
    }

    @Override
    public PrintWriter getLogWriter() throws SQLException {
        return delegate.getLogWriter();
    }

    @Override
    public void setLogWriter(PrintWriter out) throws SQLException {
        delegate.setLogWriter(out);
    }

    @Override
    public void setLoginTimeout(int seconds) throws SQLException {
        delegate.setLoginTimeout(seconds);
    }

    @Override
    public int getLoginTimeout() throws SQLException {
        return delegate.getLoginTimeout();
    }

    @Override
    public Logger getParentLogger() throws SQLFeatureNotSupportedException {
        return delegate.getParentLogger();
    }

    @Override
    public <T> T unwrap(Class<T> iface) throws SQLException {
        return delegate.unwrap(iface);
    }

    @Override
    public boolean isWrapperFor(Class<?> iface) throws SQLException {
        return delegate.isWrapperFor(iface);
    }
}
