package eu.xems.vrreport;

import android.app.job.JobInfo;
import android.app.job.JobParameters;
import android.app.job.JobScheduler;
import android.app.job.JobService;
import android.content.ComponentName;
import android.content.Context;

/** Every few hours with a network (kept across restarts), plus one run soon after a start: {@link Reporter#run}. */
public final class ReportJob extends JobService {
    static final int ID_PERIODIC = 4701, ID_SOON = 4702;
    static final long EVERY_MS = 3L * 3600L * 1000L;

    static void schedule(Context c, boolean soon) {
        JobScheduler js = (JobScheduler) c.getSystemService(Context.JOB_SCHEDULER_SERVICE);
        if (js == null) return;
        ComponentName cn = new ComponentName(c, ReportJob.class);
        boolean has = false;
        for (JobInfo j : js.getAllPendingJobs()) if (j.getId() == ID_PERIODIC) has = true;
        if (!has) {
            js.schedule(new JobInfo.Builder(ID_PERIODIC, cn).setPeriodic(EVERY_MS)
                    .setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY).setPersisted(true).build());
        }
        if (soon) {
            js.schedule(new JobInfo.Builder(ID_SOON, cn).setMinimumLatency(60000L).setOverrideDeadline(30L * 60000L)
                    .setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY).setPersisted(true).build());
        }
    }

    @Override
    public boolean onStartJob(final JobParameters p) {
        new Thread(new Runner(this, p), "xems-vr-report").start();
        return true;
    }

    @Override
    public boolean onStopJob(JobParameters p) {
        return true;
    }

    static final class Runner implements Runnable {
        final ReportJob job;
        final JobParameters p;

        Runner(ReportJob job, JobParameters p) {
            this.job = job;
            this.p = p;
        }

        @Override
        public void run() {
            boolean retry = false;
            try {
                retry = !Reporter.run(job.getApplicationContext());
            } catch (Throwable t) {
                retry = true;
            }
            job.jobFinished(p, retry && p.getJobId() == ID_SOON);
        }
    }
}
