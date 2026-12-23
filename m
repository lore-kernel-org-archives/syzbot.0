Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042798;
	b=xCqI6PyTAaj9v6el0Nlpe7BET2EYDQEI+B+AzjUGQyCI1xEpa/CdhUtfyaDZ7Smb0njE
	 T1hhZtZhX075g1koSh+8gZYk+mQLYx0g+8PTWYU0l0mpY2j3Py81KryifV1feZtfODf7d
	 84BBrpKBqgYAsWPHg96avuJGcLfINmSss7YCkc+cdMtdR7NH2tf+nkE34MV4p2265bqKp
	 00ho1yPtcQfdJTesPUV87ivDcKXwGCsyPDE4wPzKHMO9Dd6wABzUIV5pfr7Ba9YKzjDKj
	 YsMlVO/YJXxxI9ds/dXExCrh9oEB0PR4NEwQ7EXTCuLbqPgfuBVbr1G5XgtI0UzQk5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ygbM6FgIBmVJBv+jTDTx7I3SgJAU1Nz6sy1jHqRmZOc=;
	b=KPircBATbqlLUJS1jZ6K5DfqxpZW6hWk0MYa7dFaLKlJZ6KyrWDJfg2ltzr59QzDoKyC
	 MbJp2CT+nqCQHReh4q8AsnOyPLPgiOn/9DZYlrwBlS7FFfiHIjEHMZOk9frttXnuXytP3
	 wIrOfHjKqbCwm3E379KIpts28a/BVqlerWvgSTG+rH748leBxGwuTAfYTiqnIWH5VfgWj
	 JL+ifIw/J4/aoaAjFqgq2BJuR/8YDo00GuaWQT765WRivdOWe+vwbfhlaywUcG2W0luKt
	 PQMDjQJIAfbcQmNVBMgZnrBPqruolOUKPs/6/NgSFVp3HJixvFcXiV6eSrB0GXaNG8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="oK70Kp/k";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304AF606A689
	for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 16:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304AF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=oK70Kp/k
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-954564905e3so213978785a.3
        for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 08:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798042796; x=1798647596; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ygbM6FgIBmVJBv+jTDTx7I3SgJAU1Nz6sy1jHqRmZOc=;
        b=oK70Kp/keB19AilhELA8qFN7C1UcwpmOSjBK8Vvsg0Jtv++nCfLusadakinCfRo/kJ
         7oKdTxmLL4RhWhmEnX39C5XA6yCKxd5CkbqGVHIEgVfC5vKGZoVp0iMj6DjLZ8x2UMLS
         3iC6f3dP8kAps640N3zEO1+U1uFw4KE5I0QvaZ1VOeeUDpYzjWF01+dOfEVHaP8zXAAp
         hAtGNWddGRFN2KeDTRwwfoLw8npjSQRReMOJSQBY/vCuow78mpA7swlPS3zbBPSqwm0T
         G1lrGigMYK8ff4RJ5/DUyqYo5e8aJ1betvVdBlKAr276wrAdA04a615WhQFTkbDkEkjy
         iB8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042796; x=1798647596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygbM6FgIBmVJBv+jTDTx7I3SgJAU1Nz6sy1jHqRmZOc=;
        b=Cyt2IFRzahi0emUEBefwoz96dntylOdbQibbDwoFPP/Dsr1jPX3slmYHaX/D1p51zc
         fTVf/GVuFyH9n31T3/EgMZakMThTH2abRCnDLdkO4f/6A4vl2934GGbnBTfny7nIuzKa
         zDBTXMpqjWylIoJ3AMP5965OKmTmEmiVTekt8PZabcxKX/HeGxMhI214EqmbrTDyvyJP
         Pg7qA/wsN95dnDB028UgL63ntODg7KbEp/p/zyOqzhcErtfbhNVcHbOPQWSqr2wKt+Dp
         PBadAIN5FgG5oh03ALy4Or4KY6wqXwReg/5CCgAjlbQNGrAt6U5RnGIKiBQ9yXH7txh/
         HwVA==
X-Forwarded-Encrypted: i=1; AL+hErHZgoyW+AAXL1nhD8aCyVnUUQNwYt20FevAgV10NQyUPU54nRaz0WCMIU2a5CwGIZsi4SrDIZM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGAiadz0+DxbcUWIQmAQmABxJdwlQna1nmGv0GUmIpUjNM5IMYz
	TOC++3hKkbh8Zjfu8xPnMPEGvmRj4q+Z8iTLEK1L/DGYBKuVsqRrL34fieORjD5rSw==
X-Gm-Gg: AZFdTZdHd1QGFdv1d1KFCluvgD9KbV7McZ89q8fATnIPyiz33tN5WE1TVpSOSMFhMk/
	p6Z2GO4ZeDAxiiWp8bacL04c2RXezVTCETOEulGDSqAO0AVEiuUkUiLZj5pjHz2GPiQnRykDa0v
	SJP3VHWW7CbRNCgCT46UG6I4Vdob0Oa9gXJMmW8AXlooUfiz0EQCoSHYsTgam6XEUpJkHzkgtgB
	nhBQDf4A0bcDaRL2kZ1SDmQYk6SC/dfT1Uqg/evwfj1VZksCLuHW0ywUgmHMfBPNaSkGP6a/04N
	+0tUb17I5biEOG2Y7X6VINUxQLnNQlZA2RAhModqst/2b0nLjz85U63wcGwoovWE+T6KGvBTH94
	Y9xJspbMDuZ9DMVCgkJHp4TUbW0Syf66ozJ73hL7FjediBde2wT5UEfRNxQNvdnJLrK3tPcCJc+
	sdEUceRedD95bG29UDv2RW9dJmQ9oWB2pNYI9T5ke3Y+DcbYUKaOJrV+NFaDNMjzDAeFZJwLMpB
	uTpMUsehBoeQX1T5FJ/3SUKhReugYOjY9uVFlJ9RfgQbVHFygQ+lj7l5ezMI+zqrhSO+01EnJE2
	iDsUYeIASPsNHw+eu8s5P2Q3z2uhFnJTUTNdyzgP7jqLwfLocJbDcqb0dm19MBZpFR83
X-Received: by 2002:a05:620a:448f:b0:93e:e376:9b1d with SMTP id af79cd13be357-95628aace84mr1026845885a.9.1798042795968;
        Wed, 23 Dec 2026 08:19:55 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm876091285a.38.2026.12.23.08.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:19:55 -0800 (PST)
Date: Wed, 23 Dec 2026 11:19:53 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev, syzbot@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
References: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>

On Wed, Dec 23, 2026 at 04:07:24PM +0100, Krystian Kaniewski wrote:
> When a user writes a file path to a configfs attribute such as
> lun.0/file and the path resolves to the same configfs filesystem,
> lockdep reports a recursive acquisition of the sb_writers lock on the
> same superblock. Configfs attributes are regular files, so vfs_write()
> acquires sb_writers through file_start_write() before invoking the store
> handler. The path through configfs_write_iter(), fsg_store_file(),
> fsg_lun_open(), filp_open(), and mnt_want_write() then tries to acquire
> sb_writers again. Configfs and sysfs cannot be frozen, so this is a
> lockdep violation rather than an actual hang.
> 
> The extra write access comes from the last-component lookup done by
> filp_open(). For an O_RDWR open with an uncached final component, the
> slow lookup calls mnt_want_write(). This recurses into sb_writers when
> the backing file is on the same configfs superblock as the attribute
> being written.
> 
> Resolve the whole path first with kern_path(). Then pass the resolved
> path to file_open_root() with an empty name. The empty name opens the
> resolved dentry without another last-component lookup, so the
> mnt_want_write() path is not entered. Permission checks and the actual
> file open still run.
> 
> Validate that the resolved inode is a regular file or block device
> before opening it. Keep the existing check of the opened file and
> release the resolved path after the open attempt.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> Link: https://lore.kernel.org/r/b2f6dc55-7c79-4d46-8c1a-e94c41cca331@rowland.harvard.edu
> Tested-by: syzbot@syzkaller.appspotmail.com
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> ---

Acked-by: Alan Stern <stern@rowland.harvard.edu>

By the way, do you know why the slow lookup path of filp_open() calls 
mnt_want_write()?  It can't be specifically because of the O_RDWR 
setting, since file_open_root() doesn't call mnt_want_write() even 
though it gets the same O_RDWR flag.

And if you don't know the answer, can you suggest someone else to ask?

Alan Stern

> Changes in v3:
> - Explain why separating path lookup from open avoids recursive
>   sb_writers locking.
> - Add a comment describing the same-configfs locking constraint.
> 
> Changes in v2:
> - Restore the file type check after opening the backing file, as requested
>   by Alan Stern.
> - Keep rc initialized to -EINVAL and use a separate variable for the
>   kern_path() error.
> 
> v2: https://lore.kernel.org/all/20261221145516.1166281-2-krystianmkaniewski@gmail.com/
> v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/
> 
>  drivers/usb/gadget/function/storage_common.c | 25 ++++++++++++++++++--
>  1 file changed, 23 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index f026cb714ee1..4beabb10b44d 100644
> --- a/drivers/usb/gadget/function/storage_common.c
> +++ b/drivers/usb/gadget/function/storage_common.c
> @@ -24,6 +24,7 @@
>  #include <linux/file.h>
>  #include <linux/fs.h>
>  #include <linux/kstrtox.h>
> +#include <linux/namei.h>
>  #include <linux/usb/composite.h>
>  
>  #include "storage_common.h"
> @@ -182,21 +183,41 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  	struct file			*filp = NULL;
>  	int				rc = -EINVAL;
>  	struct inode			*inode = NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
> +	int				err;
> +
> +	/*
> +	 * Split lookup and open to avoid recursive sb_writers locking for
> +	 * a backing file on the same configfs filesystem as this attribute.
> +	 */
> +	err = kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (err) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return err;
> +	}
> +
> +	inode = d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
>  
>  	/* R/W if we can, R/O if we must */
>  	ro = curlun->initially_ro;
>  	if (!ro) {
> -		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
>  		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
>  			ro = 1;
>  	}
>  	if (ro)
> -		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
> +	path_put(&path);
>  	if (IS_ERR(filp)) {
>  		LINFO(curlun, "unable to open backing file: %s\n", filename);
>  		return PTR_ERR(filp);
> 
> base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
