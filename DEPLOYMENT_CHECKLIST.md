# Deployment Checklist

## Pre-Deployment

- [ ] Frontend built successfully (`client/dist/` exists)
- [ ] All dependencies installed (`npm install`)
- [ ] Database schema created
- [ ] Environment variables configured (`.env` file)
- [ ] Default admin user created
- [ ] Database connection tested
- [ ] JWT_SECRET changed from default
- [ ] Email/Telegram notifications configured (optional)

## Security Checklist

- [ ] Change default admin password
- [ ] Set strong JWT_SECRET (minimum 32 characters)
- [ ] Update database user password
- [ ] Disable MySQL root remote access
- [ ] Enable HTTPS/SSL in production
- [ ] Configure firewall rules
- [ ] Set up regular database backups
- [ ] Review user permissions and roles
- [ ] Enable audit logging
- [ ] Set session timeout appropriately

## Database Setup

- [ ] MySQL server running
- [ ] Database `pharmacy_db` created
- [ ] Schema imported (`database/schema.sql`)
- [ ] Initial data loaded (`setup.sql`)
- [ ] Super admin system tables created
- [ ] Indexes created and optimized
- [ ] Backup schedule configured

## Server Configuration

- [ ] Node.js v16+ installed
- [ ] Production environment variables set
- [ ] Port 3000 available (or configured port)
- [ ] Process manager configured (PM2 recommended)
- [ ] Auto-restart on failure enabled
- [ ] Log rotation configured
- [ ] Monitoring tools set up

## Testing

- [ ] Login with admin credentials works
- [ ] All API endpoints responding
- [ ] Reports generating correctly
- [ ] POS transactions working
- [ ] Inventory updates functioning
- [ ] Stock alerts triggering
- [ ] Bulk import tested
- [ ] Multi-branch operations verified
- [ ] Backup/restore tested

## Performance

- [ ] Database queries optimized
- [ ] Indexes created on frequently queried columns
- [ ] Static assets cached
- [ ] Gzip compression enabled
- [ ] Connection pooling configured
- [ ] Memory limits set appropriately

## Monitoring

- [ ] Server health check endpoint working
- [ ] Error logging configured
- [ ] Performance monitoring enabled
- [ ] Disk space monitoring
- [ ] Database connection monitoring
- [ ] Alert system configured

## Documentation

- [ ] User manual provided
- [ ] Admin guide available
- [ ] API documentation accessible
- [ ] Troubleshooting guide ready
- [ ] Backup/restore procedures documented
- [ ] Contact information for support

## Post-Deployment

- [ ] System accessible to users
- [ ] Initial user training completed
- [ ] Support channels established
- [ ] Backup verified and tested
- [ ] Performance baseline recorded
- [ ] Monitoring alerts configured
- [ ] Maintenance schedule planned

## Production URLs

- Web Application: http://your-domain.com
- API Endpoint: http://your-domain.com/api
- Admin Panel: http://your-domain.com/super-admin

## Emergency Contacts

- System Administrator: _______________
- Database Administrator: _______________
- Technical Support: _______________
- Hosting Provider: _______________

## Rollback Plan

If deployment fails:
1. Stop the application server
2. Restore previous database backup
3. Revert to previous code version
4. Restart services
5. Verify system functionality
6. Notify users of status

## Notes

Date Deployed: _______________
Deployed By: _______________
Version: 1.0.0
Environment: Production

---

✅ = Completed
⚠️ = Needs Attention
❌ = Not Done
