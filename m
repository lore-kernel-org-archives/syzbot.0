Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519528;
	b=Mrw1r9Gfdp1CwH4KKhTEq70tTaZq2ar+JC1JKBETEegREozdi4JJ7u6bzdxXInagMbra
	 0CUc/kq/j03S+PerAosdS92PjEkQ/4AzxVsfy7SZwBCckF3eHsvkZ81QL51KyV4g+5Am4
	 9QA29JJm3SsY5xY+j+EeUvKgWOh2tBkkCNas5pZwYXgKiSYuxtR2nGdSneDKnv5tvVt9a
	 A1DAK93Aix5Z2Ky8zkdlMxZ5eB9uO9DbxMb+nZF4j1zO/0pBtwJcr3BolVhof/PgB6Kko
	 nIyJbFDBD8KEq+JPcNalgCOy80bXh3hfEk1JoV2PVmI+C+WxyZmC7ZelSchKh20tp3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mAxCEyUUyB1G+Q9L6MnOcdkgmt/m/fJladmmjcaRhZg=;
	b=k4JWCSmm0wwACOIsGS9lh8Gga8sBiO39TWZKNVL3hudBkUV0F9Zh8epqJRcPeQ/hyBN/
	 LRIomf3I9X49Fz0IWoMovEiniDgtkYyS6sRANAz2smoX04rlozGbfrWZTfgFRpyqwOy1f
	 qtMQUohY1axmBV757z37hrJc1zEb57z+Iu7HpjaeVnjT+JXjNY3x4QlqkyHQko7Ev23tC
	 ZS8xtc6JOqmZFgdwsLOPSmyXs0RVsXsaL9l7Q+fNi8WC7OHvuqSwe+5ZTBdo9g0Sn/3UW
	 WCw6ahhGZeWjEZ+E01yh9xiaedViuCL+IbS8H0FPhMnyX70Tp93z4wckSeo5EwidpPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=BuU78rv3;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5272B606A329
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 14:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5272B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=BuU78rv3
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-924577537d3so1933226d6.1
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 06:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797519527; x=1798124327; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mAxCEyUUyB1G+Q9L6MnOcdkgmt/m/fJladmmjcaRhZg=;
        b=BuU78rv38dzYzbFoqTFuC0wYTU8DfQ7M7Av5HCoZ/gw3jwEQBCV/NKc5Lj4QsYA18s
         oxeL884zl2/mfvqpjYMZVg7xKjd88nYkmpkDRZbxuJUYqnHDQu3Na5gOMxKiAWi+ZAXs
         8OJtloV2hJ2gCaZ7QbuvSBMQ8avm98e7hI6xhbpLEhURWrQuHe9Ze/tqF+mUEN34kTW+
         ra2SdWFzDGK2J9veT4jzz3FZ5M1q4t7pYBrUSeswtUZamoniJjjROaAVGCodl5IhuukY
         5ar+LMVTOc6kG9xQobTWTFBn8cTPLfffIB9AvwLem+A8nD2WhkfQZfkvzKui/ifpSyQC
         DNow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519527; x=1798124327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAxCEyUUyB1G+Q9L6MnOcdkgmt/m/fJladmmjcaRhZg=;
        b=WB8L00tXTwYmTbyIoxFnWAJxI7yl81LliG6TNaTTfIrVf/4j+XEP+3A/H+20UjPu6X
         ftYt9beiVO8K7Zr1jtrRR4fnETZFSfNKybdFMpUnf0Xdp8tLbxvOtQGSrERZzyXvhF1J
         YBtJjJaJsnw5VbshWzG0qyr9HNE1xlnix0qF8ElKMJIAd+OiAfsYycTEWZRs3qbp28l/
         FVaOAYjkFyD2Wk7HWJ4QR+y3isLFAapD1+KPDcLwWggh8gF1JWTWgYH1OXwZf/xO4h6B
         KCRP0gxJC97pKv0HUEpNkomX7w8WiqdrWlN8QsbGLsWf38VAzNQU4akipnNybUuoUDRR
         7otw==
X-Forwarded-Encrypted: i=1; AL+hErHEiY7WUR5w13YEHW8cDJY5hZMpLnl0wQ300PIjoE9j452eKkn9l4VeLtLcyPiI9Xy0e9AGedo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFjfB3I5AM+1z5ZSgU9Ul5wTzYu3pGa8w53mP4mo+TuRZEG2nIQ
	lq/4MQAP7MqEj4jKloBO50nae1xMxVIlH6npQ/zvKBRjF+Ss2yVHBqnvokpDkX0mSw==
X-Gm-Gg: AZFdTZcVqrdHDhMQhbQPx0OblZZP4XeqCV7VTbI60cRW2GQ2XWKWSDm24WONRR+wxQH
	f9HMRC4mbdrIRRrkel0qsYOvEiDDX4jWxaD7LVyH37OWQdVeXr5cdsjNY1vICrWZTpWgbx+8X/b
	UVz7b4BgnY9t7r8y58BG8Tx8VQAxTNtvHqtQn/SlSLS4t3qbtChiRVt1KICFvfa5gFgypo7VlXf
	uym6YaiXhMKPsvz/2zkfy7nnvpZzgCOoco1UF0v9dEAuTaxU3KjHEA4Ij15nTUAoJ+G4VWDG4xK
	G1p5TCqp45XPQ0o+gYMu8Ls2UonPVbN1zE4H6r2NmLiygJGiJwE6SOktVy3wnrIWoH9mYrL3UR7
	7/0RzOUWGk5phkoOJPAew79EMCeCvN6gCWabG7zlHdhfrMJNqAQO2xn+vFqiX3DgUF1m/XCrel6
	JtfSwb9VhEMmn/4YVHHbeaexuG2Q+5/jqiKL2RKQULLhZTYKEKF4FEVcC5iDkESxevvjBEFWbUM
	UZV+/evv7NscYxl3xEjEgc1TSzLOdAYiIJnDNLRQEqVUDUr7OsB1mnwlJUkiS6EeXjZnnmcnqHd
	YY07JUzvZ0amjoytTHwR572gwjW3gjVapHmz1b2gfHrFza6gd3+F1eoI/uPt+YAsRT3lkL+nmTx
	W8H9IwmMK5Xlz9A==
X-Received: by 2002:a05:6214:5344:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-924533a6863mr36954996d6.50.1797519525665;
        Thu, 17 Dec 2026 06:58:45 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841e7asm46156526d6.34.2026.12.17.06.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:58:44 -0800 (PST)
Date: Thu, 17 Dec 2026 09:58:42 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-bugs@googlegroups.com,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	linux-kernel@vger.kernel.org, syzbot@lists.linux.dev
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <1e27dfcd-a8b0-447e-9396-6ae4add72e7d@rowland.harvard.edu>
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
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
In-Reply-To: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>

On Thu, Dec 17, 2026 at 09:05:10AM +0000, syzbot wrote:
> From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> 
> When a user writes a file path to a configfs attribute (such as the
> lun.0/file attribute of the USB mass storage gadget) and the path resolves
> to the same configfs filesystem, lockdep reports a recursive acquisition of
> the sb_writers lock on the same superblock. Because configfs attributes are
> regular files, vfs_write() acquires sb_writers via file_start_write() for
> the configfs superblock before invoking the store handler. The call chain
> vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
> filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
> on the same superblock. Because configfs and sysfs cannot be frozen, this
> report is a lockdep violation rather than an actual hang.
> 
> Fix this in fsg_lun_open() by resolving the filename up front with
> kern_path() and validating that the target inode is a regular file or block
> device before opening it. The resolved path is then opened with
> file_open_root() instead of filp_open() and released with path_put(), and
> rc is explicitly set to -EINVAL if the opened file is not readable.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> 
> ---
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index 75831f2c7..aa0b70f7f 100644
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
> @@ -180,23 +181,38 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  {
>  	int				ro;
>  	struct file			*filp = NULL;
> -	int				rc = -EINVAL;
> +	int				rc;
>  	struct inode			*inode = NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
>  
> +	rc = kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (rc) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return rc;
> +	}
> +
> +	inode = d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
> +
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
> @@ -206,10 +222,6 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  		ro = 1;
>  
>  	inode = filp->f_mapping->host;
> -	if ((!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))) {
> -		LINFO(curlun, "invalid file type: %s\n", filename);
> -		goto out;
> -	}

This leaves the driver vulnerable to a TOCTOU failure.  The first check 
of whether the file is regular or block gets made before the file is 
opened, so in between a malicious user could change it.

There's very little overhead in doing this second check.  You might as 
well keep it.

Alan Stern
