Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244772;
	b=K/jbsFStcDNlLK3NdmdA7h68RTCWV3MKlzVB/pvJgcGvzYFVYfOmKRf+XjorMYOeq8L+
	 KarXXvwsgYx4f1yL3q6Tso6C8YK8w1XNysmWCdNdJsTDjziR+pVvl/RgPJQjvw/BYzDS0
	 xzBAnSr8aGFskrlouFeVT7DHDItWar8csFklmjtQqxqQxiiIIjhcsl972KK6/HWZ+/KFa
	 N4VHav0jZHGzFBm9oTZCck74ZnMNYL2Wo453MkWOeDE1hgnhG1/jMlnC5mnY2t5nFuowm
	 +kUIXocrAkelOe8J1AsN3q+CYhey4CtC571e+amTRpgJjkH3ceylYtSzFx5vbuAibtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qToo4rTr67vIaeDf2MsoywnuM0I1/X9fIKScQkJAR1U=;
	b=mwPrJRXOfw+BjeIEgguuqg14+6HobjcupPABajcbqEkKP8NXqCpVtffJcJ7ltfkCmB3X
	 A9Eega6PjHxlkM7f5GE+Cz9yQPOH3zwgfgWruugLMFtYg2ZhndwxX+pkqjfwb4qSU2JbY
	 9WV9RpWj1wPA6m6Lo4Uhu0uZxUZLpbXB1sKxz77drdd/9gBHVn6uxtVwvvuvNC9f1itPt
	 CY7rJtDQEpLVISbfISr9k6ilGiFzad6PL+ZbgzgZyITRN659YL7gWpRPplxjw06GA8L8U
	 YXcVyF1CHv4dbrTq6UjYq+AaekwIKiZhJAP1zGars/mtM0hBGMY+U8pQ9+PTCV7bOUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I6P/lT0w";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A264606A31D
	for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 10:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A264606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6P/lT0w
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so4040040a12.0
        for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 02:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244771; x=1797849571; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qToo4rTr67vIaeDf2MsoywnuM0I1/X9fIKScQkJAR1U=;
        b=I6P/lT0w+0/QQ6V2DK1hXhAKflQ3y+07upqkMdz4ykiqBXsMb7As3xD3X9wuzzVgoX
         FQO6CkY+uYjDXOENHwEvy4kO9VQ1OviGQUR46PwNZr+mv+CibId3l5s2tCHWL5bJSLgl
         X2K8PBXRkqX4lXl9Y6snAliRDUEBev536tSksUSVM/Xl6eQZUAW1DLt2l8KQS66VG1dk
         BTF5J21YujVldU1FWODroSlDJ+ZviI+BY0aElJjGux+k4ITEU5OalrAN9r3FC/bkIoo3
         Xm89GUX5FJrPCUKcnrlT5LoJiVmlgfoBmgNBbf2+3JbDXHMa8VG06V0YMyxI3JlNkL7d
         73Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244771; x=1797849571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qToo4rTr67vIaeDf2MsoywnuM0I1/X9fIKScQkJAR1U=;
        b=fWVfkhey6OpQqxGu65KGOnLiYNbFyhLrO6PDOp/y2cns4ALTF4IRwE/HkahHT+Fo8r
         7osNCnwfkV5QBPIpFY/5PdNpf2WQIi3t8OM/H5SQs1ygStKtVVXYyIg0Nls5sSO5w+5D
         BFaxJBvumk0f579L5h3kXlEtDiT3mFXbTmWmZ8ZhjCHt56Z8ti2vmp15kDSq77aITZJ0
         jh3feYzAxE5//KrOkTS4jS+LW10SDBIu02ZnX86bFsQo2pxzIhiwlTNMkpKyWIIMNQK6
         FUq1GIGNj8Dw9r6RWDcm3KCQIaU3l+sfl/sUQ4+Pe3l4gAuvEZFGS36FddQG8lkBLWug
         sH7g==
X-Gm-Message-State: AB4q+uFJ53IVXs653a6WmDTtmhbixi3h6LcOVEZH/zU1dnv/y475KsxD
	xOLitpI6Qiv+Hllx8E7yZUXfDa3WJXXPcTcYHackvTdm2TBR8+FxcJgO
X-Gm-Gg: AZFdTZcRLcYgIE9RBPda1np8K3nXjZ+pdy6g/iYQa4LPWoYAfYEZAOcDvynD6w3de8r
	WHclmoEuZfh8T+EkJ+wb0g1zMLG4mOmhE5hMBzmF1Ak2FYnb5HKNmSXuFLe2iAHy97B2qPsUmvb
	pJK2uSkhHBIz8RD3v0H3yyYtn86+Naph2zYHYwK8rmN0TyyzIl8+CpToJFW98fpA2X7j2LsQ1Yy
	DXGVoJECLM3ia3uoERWy6Ub4Wh9m1HPSEP7ghTHo1SxlPHS/utu1Sxrj8EPE2hEbBhZnGlUejEN
	DHNIEw74dsiOk+rvojEV8c9C98QaDfZPEGBF9XfYVdp8ppx11/7ZYzE/iIblbF+TI81QD/1phsQ
	SYv0YCy9l0yEEhGSBV/maeSv5gWzWhS7dKAQ3mG2AY8ioJhR4F73pYZW/FZiLCi1f1DJucwOBn9
	iLIAOrx2G+i+QX/wRUSPh52W9tqJORKn/ZRJ5QDO9b8Qz3aTIpYvmgdmgr1j50XJwrKgIP3pGBS
	XerGhZx7GxJICLEPV9OIGal8bL6LQCLWFd3RpCSig6Z7joFkAvcmUrEB1Cmvr+oewy2Cg9Di7SW
	wBIA/0cj9XBJUkZyCIypsuUseKESmfqvDdeiDb8qfJDaTKDEn8F0G+wR4WOKFfFoWlSLHmvRDDL
	C9vMnvBjDWLyWzA64Yg1XkdF6hVey1COCmBT6WOAM3HP4WGTh0mTkHdvRtfwjOCuF40Y5Deuulv
	bIQO1hvnwOuY5sM7RoyWy/0tfMNbUcos3Sh4J53Cqjj+Sjy9kSOrMCHud3YY14Sbo=
X-Received: by 2002:a05:6402:2707:b0:6bc:a8dc:54fb with SMTP id 4fb4d7f45d1cf-6c3c3abce0dmr2806250a12.4.1797244770350;
        Mon, 14 Dec 2026 02:39:30 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9df4sm1823722a12.2.2026.12.14.02.39.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:39:30 -0800 (PST)
Message-ID: <5ca7237f-7ed0-48fc-928b-0f6ab5f3e143@gmail.com>
Date: Mon, 14 Dec 2026 11:39:29 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] usb: gadget: mass_storage: defer file open to
 workqueue
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <dba5bf38-fc4a-4f36-9069-397e269115ce@mail.kernel.org>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <dba5bf38-fc4a-4f36-9069-397e269115ce@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 8/5/26 14:23, syzbot wrote:
> When a user writes a file path to a configfs attribute (e.g., the
> lun.0/file attribute of the USB mass storage gadget) and the provided path
> happens to reside on the same configfs filesystem, it triggers a lockdep
> warning about a possible recursive locking on the sb_writers percpu rwsem.
> 
> Because configfs attributes are regular files, the VFS layer acquires the
> sb_writers freeze protection lock for the configfs superblock when the
> write() syscall is issued. When the driver's store method subsequently
> calls filp_open() to open the backing file, filp_open() attempts to acquire
> the sb_writers lock again for the target path's superblock. If the target
> path is also on configfs, it results in a recursive lock on the same
> superblock, which lockdep correctly flags as a potential deadlock.
> 
> Fix this lock inversion by deferring the execution of fsg_lun_open() to a
> system workqueue. By executing the file opening in a separate worker
> thread, it escapes the lockdep context of the write() syscall and does not
> inherit the sb_writers lock held by vfs_write(). The store method uses
> flush_work() to wait for completion and return the synchronous error code,
> preserving the existing API behavior.
> 
> The lockdep warning is as follows:
> 
> WARNING: possible recursive locking detected
> task is trying to acquire lock:
> ffff8881899b0500 (sb_writers#12){.+.+}-{0:0}, at: mnt_want_write+0x41/0x90
> fs/namespace.c:494
> 
> but task is already holding lock:
> ffff8881899b0500 (sb_writers#12){.+.+}-{0:0}, at: file_start_write
> include/linux/fs.h:2733 [inline]
> ffff8881899b0500 (sb_writers#12){.+.+}-{0:0}, at: vfs_write+0x231/0xbb0
> fs/read_write.c:683
> 
> other info that might help us debug this:
>  Possible unsafe locking scenario:
> 
>        CPU0
>   lock(sb_writers#12);
>   lock(sb_writers#12);
> 
>  *** DEADLOCK ***
> 
> Call Trace:
>  <TASK>
>  sb_start_write+0x4d/0x1c0 include/linux/fs/super.h:125
>  mnt_want_write+0x41/0x90 fs/namespace.c:494
>  path_openat+0xa7b/0x3850 fs/namei.c:4860
>  do_file_open+0x23e/0x4a0 fs/namei.c:4892
>  filp_open+0x16d/0x1d0 fs/open.c:1343
>  fsg_lun_open+0x6c/0xe00 drivers/usb/gadget/function/storage_common.c:194
>  fsg_store_file+0x19e/0x400
>  drivers/usb/gadget/function/storage_common.c:455
>  configfs_write_iter+0x33a/0x430 fs/configfs/file.c:229
>  vfs_write+0x61e/0xbb0 fs/read_write.c:687
>  ksys_write+0x156/0x270 fs/read_write.c:739
>  do_syscall_64+0x174/0x580 arch/x86/entry/syscall_64.c:94
>  </TASK>
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-3.5-flash Gemini:gemini-3.1-pro-preview syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=43881a07-9f58-4a9b-b110-6696a48ed088
> To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
> To: <linux-usb@vger.kernel.org>
> To: "Andrzej Pietrasiewicz" <andrzej.p@samsung.com>
> Cc: <linux-kernel@vger.kernel.org>
> 
> ---
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index 75831f2c7..45842f8e0 100644
> --- a/drivers/usb/gadget/function/storage_common.c
> +++ b/drivers/usb/gadget/function/storage_common.c
> @@ -24,6 +24,7 @@
>  #include <linux/file.h>
>  #include <linux/fs.h>
>  #include <linux/kstrtox.h>
> +#include <linux/workqueue.h>
>  #include <linux/usb/composite.h>
>  
>  #include "storage_common.h"
> @@ -434,6 +435,21 @@ ssize_t fsg_store_nofua(struct fsg_lun *curlun, const char *buf, size_t count)
>  }
>  EXPORT_SYMBOL_GPL(fsg_store_nofua);
>  
> +struct fsg_lun_open_work {
> +	struct work_struct	work;
> +	struct fsg_lun		*curlun;
> +	const char		*filename;
> +	int			rc;
> +};
> +
> +static void fsg_lun_open_work_func(struct work_struct *work)
> +{
> +	struct fsg_lun_open_work	*fwork;
> +
> +	fwork = container_of(work, struct fsg_lun_open_work, work);
> +	fwork->rc = fsg_lun_open(fwork->curlun, fwork->filename);
> +}
> +
>  ssize_t fsg_store_file(struct fsg_lun *curlun, struct rw_semaphore *filesem,
>  		       const char *buf, size_t count)
>  {
> @@ -451,8 +467,17 @@ ssize_t fsg_store_file(struct fsg_lun *curlun, struct rw_semaphore *filesem,
>  	/* Load new medium */
>  	down_write(filesem);
>  	if (count > 0 && buf[0]) {
> +		struct fsg_lun_open_work fwork;
> +
> +		fwork.curlun = curlun;
> +		fwork.filename = buf;
> +		INIT_WORK_ONSTACK(&fwork.work, fsg_lun_open_work_func);
> +		schedule_work(&fwork.work);
> +		flush_work(&fwork.work);
> +		destroy_work_on_stack(&fwork.work);
> +		rc = fwork.rc;
> +
>  		/* fsg_lun_open() will close existing file if any. */
> -		rc = fsg_lun_open(curlun, buf);
>  		if (rc == 0)
>  			curlun->unit_attention_data =
>  					SS_NOT_READY_TO_READY_TRANSITION;
> 
> 
> base-commit: 075b74841bd0065a3bda3440873c747938e69b68
Please drop the workqueue deferral and keep the open in the writer's
task.

Running fsg_lun_open() from a kworker does not remove the recursive
freeze protection. The writer still holds sb_writers of configfs while
it waits in flush_work(), and the kworker still takes sb_writers of the
same superblock in open_last_lookups() when the name is on configfs and
misses the dcache, for example an absolute name below the configfs
mount. The nested acquisition only moves into another task that the
writer waits for, and on a freezable superblock that deadlocks as soon
as a freeze is pending. The same deferral was proposed on linux-usb in
July and rejected for this reason [1].

The kworker also changes what is opened and with which rights. It
resolves the name with the root, working directory and mount namespace
of init, so relative names, a chroot and the mount namespace of the
writer are ignored, and it opens the file with kernel credentials, so
the permission and LSM checks and the read-only fallback on -EACCES no
longer apply to the writer. The reproducer passes only because its
relative name file0 no longer reaches configfs.

Instead, change fsg_lun_open() so that no write-intent lookup happens.
Resolve the name once with kern_path(filename, LOOKUP_FOLLOW, &path),
reject anything that is not a regular file or a block device before
opening it, and open the resolved path with
file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0), falling back to
O_RDONLY on -EROFS or -EACCES as today. Drop the path reference after
the opens. With an empty name there is no last component to look up,
so no freeze protection is taken, while may_open(), the LSM and IMA
hooks and the read-only fallback still run with the writer's
credentials. The type check after the open then becomes redundant, and
the remaining "file not readable" path needs an explicit -EINVAL,
because rc no longer starts with that value.

Please also rewrite the description for the new change. This is a
recursive acquisition of sb_writers on the same superblock, not a lock
inversion, and moving the open out of the lockdep context of write() is
not a fix. Mention that configfs and sysfs cannot be frozen, so the
report is a lockdep violation and not a hang. Keep the existing Fixes
tag for ef0aa4b92cf1, which made the backing file settable through
configfs.

While rewriting it, a few smaller points would also help. Use the
subject prefix "usb: gadget: f_mass_storage:", which most commits to
the mass storage function and the commit named in the Fixes tag use,
and replace the full lockdep dump with the two acquisition sites and
the key call chain, vfs_write() into configfs_write_iter(),
fsg_store_file(), fsg_lun_open(), filp_open() and mnt_want_write(). The
dump is longer than the rest of the description, and several of its
lines are broken in the middle of a frame.

[1] https://lore.kernel.org/linux-usb/085a5b28-97c3-4934-9006-bb140c45ebcf@rowland.harvard.edu/

-- 
Krystian Kaniewski
