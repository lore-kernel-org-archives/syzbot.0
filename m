Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300675;
	b=OwpuZryjPUEv6yspnR3E3FiIIBLcCaM3Ajkg5bhMHmWL+rVa2io8g8MY/YlM+CCNHJ/Q
	 JFaiPhVysmLDSa3gfDw5qubtDZvkXfbzYhYBzn4csG6/Bib/QoAcPcJP7FkxlBmbMtYaF
	 3/qP7BBuOs9jUwJ9C0QvjKmDp8K0LauMUf5NgV3d+jgfK5R2PPy+xBK+WHXeLVlyujdnQ
	 FY9U2GKy+7hmWBH8nIpLjCbhWx3GL+K0i/cZHZOu3vwsgvolIeDVgWRbsY3YFdHRfy9NL
	 NZ90WBHw8lqV6K5bqRY1lVSHLqKNqpCWvQPZlY/CdZuOuyxsUf/l09rELLcfx6nLRpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300675;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H54/8KV5L0ivMSE5O90rTFLx5kkk1nwXFUb+0wUYJvs=;
	b=3Baj4jYFhiz3FhUg670w2qEnhlplxIiUQYV/AQZXH+lAlnrSEQW2DWyvDa/lm4RejVQA
	 7OuoNyqP03vahWHqAwrJBbVBK2FGS16PFmO2vMrAN4UjormOjnMg/UTDA/foyrmTDLxP0
	 mnbf3Prt8dWiciKObEOd5XqcmdkxJIIlFTlQkJ+A84tKNsPArdW1N5rxG70kmkOYkbFTy
	 Ftl9iZuUqJJ+kfUVJETxbqsR5a7vAffAulbcnk1Zut22hh1RPGjzrAOVQ1XEP7HxdNGAn
	 Dw3PhyiHpDwPmZMg+C6cWk8OiSelRB0PdmqPlg0ulEw2DXzLn2I/5AwgjeCdA2ZkQUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0S2wDTZh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372D5606A33D
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 12:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0S2wDTZh
Received: by smtp.kernel.org (Postfix)
	id F3D8F1F00898; Thu,  3 Dec 2026 12:24:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796300674;
	b=t3hLEdwxtbx12m20sBO/gvnRDEvM7Q4yT3mbZtFgyW2hlra5e1begmmLw6ZxTvawh2LS
	 5y7fvcWvPK+1+dWYn9vGY2NkOeWHEPhug7yQv2D7XcLptmwvR8vCSH5z+xC48CjTB/KU6
	 JOmiyd+eVzRYWlM4qR3T13yhlYuilLEabHcSRYjbtkDmFd7sH7SzlZ04UpDTFWGaPFujE
	 VMlK4th8NElJKEKWRS1KIZsuDG5m8AtshjUYTzlDYhD9LcZ1NW49OTdityzUJBDdjDu9f
	 qf8MrJdc9fjOLRLtutKyrl+M8htoc0ODazjfBQ0tWq8Gftnoj41QSO/L0ptQn90aeHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796300674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=H54/8KV5L0ivMSE5O90rTFLx5kkk1nwXFUb+0wUYJvs=;
	b=r73sTuJVNGfidT+GkLUP7Pw5aIP7heHHm2ai5g+ZpapbzplCjSyRrplzc9NJcpADbWXK
	 oeE6pM8s9ZgtGlKpZ9O5wKCmbhFjfbmbipv2nv4VWBD7gdcmAenoUtAZYTSORjeaD5uLk
	 XLRJGcdJz4GHM36X686MlW4w9WI2wbBdEQgWVdPBO35YwYlFwQqVZMpiClWsAgsxbOqdC
	 qh4sr/ufofuS/DMfalOt9++/wsVqhalqT/9fmmVgHK/cGZB+OWloyj7XjbJve/FEQjwvK
	 IlXqWw6Ih47q3N44mbzPyAHpx6y1+osnZncoVEcGdxxRU4uA79rLZPHOVEPNlDZtW9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0S2wDTZh;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F9851F00896
	for <syzbot@kernel.org>; Thu,  3 Dec 2026 12:24:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0S2wDTZh
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 5F9851F00896
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so17920867a12.2
        for <syzbot@kernel.org>; Thu, 03 Dec 2026 04:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300673; x=1796905473; darn=kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H54/8KV5L0ivMSE5O90rTFLx5kkk1nwXFUb+0wUYJvs=;
        b=0S2wDTZhaf+qGX9evqX1hkvY/pXWHdWc/0rwq/turXcr+VTrczi4AbC7B6WK1PVyjY
         Tn1vw8y/xf9AY24M15eb3SgFb6ZeRrHyj1gGGP+ErD1hgUusg3H/dn9QoYlILs2wF3DC
         V3F81jrClZEsht7SryhuxVWaascicP+zb8VB6nyuZ8gvAd1RU/ybAvyoZmpVhXSWOqV/
         xb7qxX3RdVOJ2NTF1xuIGib3LhYYapvQ5P21DRCcprVg6XdOBREgOg69biCpWkvbNgxm
         NGl4c16WZ5GImN55h/9lc7TOTU4aJjsCypTNCJPZTNksOc8Er5HzcL+PtrNYSgbX09F/
         MVow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300673; x=1796905473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H54/8KV5L0ivMSE5O90rTFLx5kkk1nwXFUb+0wUYJvs=;
        b=rNQb0ZOkC9YXHkB19k60M5OosVPuimuNJwuX1cAxL5C3Lhm6zLckCydgHwa3qyenwy
         Bb2Wu/SA8RgvxW2fl4oekmmFbgmNEmKkCCtIr2cGWdw/56xxV3O1vkllgcw05ItrTzMC
         6Hfqlm5+42nW5PSUPMT+3IpYEWam98c0qHRnnBwhfa3R4nO/4mzv8Yu8HfsIxnHc9x4b
         PqWP959Lgt2DDN/cMKVZt9bXnMtNOROeN7bS7D4YxziQJmvPgJAL0S/C/MwMuGVJarXe
         tciVWcPvaqZeQO7aMIy3TEtbs+Oayac2UG7hxxeyveiv5FzcAWZukqfysOw+EQD/qmS1
         Kmdw==
X-Gm-Message-State: APuU4Z8yrYMXVeMQ1c4d/KRGgpKCcXSDFWcRPhZSkXSwDcfuIaaFzbdQ
	/+Ih6qiMjhS88CORlqdnhw2UUJAGQf1XEanyIASDlHnPE4myWeuBqY5cQ42+qlHmZRM=
X-Gm-Gg: AZFdTZd1W8Hbp/gSVinhMHygbnxjf5kbfRX8vRa0zb42aDJ7X8a6cho7wQ0mbwgoFLT
	QV0SuifY62VjbNV/Y77Ou8s/H129tG5R8MLVurwhZ+XOHDfu+Ikvc9KqQB+Fgp37pRzwJuNiBJr
	Uhg+osRmednhqVYHzFzUdUBgkYegCt/mDEiv08s6sDHVXqhh3tk22xcAfjTuiH/FJlvTwZXKCxR
	vRvC+vOer8FMsRuN6vlOy6m7srXXDFrsKobGK5kR+E6zp50H7xrWN8+AJYZgNuRyYsbEfgCxrzg
	xj48V8MF6IGKO+iiZqF/xty9TjNYUyzrGL997d4YHWtRzcTVcKWS8HTvzef5NicPbLkhQf/1GFW
	zh3fEmwIgxwaAT5hTnL5RAlEgwVjfllKv3vRyBBFKqKX6Hde7b1MIJ+20luNCD5PhP73ofYPm0r
	y2wrktz/w62Y1hDfGxD/tCQMkIgjGwpBL2WQKIBwqHiQAvGEtptTKIC5qmDxzUgeYCGQbFwKE+y
	rtC6hmhav/4bGshibZ9ALrSy/5sZOxDykkaa8BYgS4pNiVQEi3frB4p9bQfOG4UgYAarVnLJlf8
	bxZSG1hvUJPprtE2Zf/P/FOJCIRntR+eGVpm5TWGfuKETMQJiPT1WNy5xUkPPchpthTb/rRWu2U
	P5h5rmXJhhhvSsoLV/6BMJOrtmeZXGu58kr0HhUgjUqXL+Eb9p53E4JWl1o5pzHkDwnyRTYhjmY
	ErTiXay+fMFufI9UAZ77VttzVPQbEoYkAEzLEH/TpoolkMA/K0Fez6s6IUQDG30nI=
X-Received: by 2002:a05:6402:2422:b0:6bc:6bba:1e5b with SMTP id 4fb4d7f45d1cf-6bc6bba2344mr3501213a12.17.1796300672486;
        Thu, 03 Dec 2026 04:24:32 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcab248dd5sm304117a12.8.2026.12.03.04.24.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:24:32 -0800 (PST)
Message-ID: <efea3e5c-b5aa-401c-bf7f-7fc2185ddcf0@gmail.com>
Date: Thu, 3 Dec 2026 13:24:31 +0100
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
Subject: Re: [PATCH RFC] media: dvb-core: fix double dvb_device_put() in
 __dvb_frontend_open()
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <1e0e7f47-1fbd-48d4-8f9e-171d19660d37@mail.kernel.org>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <1e0e7f47-1fbd-48d4-8f9e-171d19660d37@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 03:17, syzbot wrote:
> Opening a DVB frontend device in write or read-write mode can trigger a
> reference count underflow and slab-use-after-free on struct dvb_device when
> __dvb_frontend_open() fails after dvb_generic_open() has succeeded.
> 
> BUG: KASAN: slab-use-after-free in dvb_device_open+0xc4/0x340
> drivers/media/dvb-core/dvbdev.c:99
> Read of size 8 at addr ffff88802d61c618 by task syz.0.20/6514
> Call Trace:
>  <TASK>
>  dvb_device_open+0xc4/0x340 drivers/media/dvb-core/dvbdev.c:99
>  chrdev_open+0x4d9/0x600 fs/char_dev.c:413
>  do_dentry_open+0x80e/0x1360 fs/open.c:1000
>  </TASK>
> 
> Freed by task 6512:
>  kfree+0x1c7/0x650 mm/slub.c:6930
>  dvb_free_device drivers/media/dvb-core/dvbdev.c:616 [inline]
>  kref_put include/linux/kref.h:65 [inline]
>  dvb_device_put drivers/media/dvb-core/dvbdev.c:629 [inline]
>  dvb_device_open+0x2b8/0x340 drivers/media/dvb-core/dvbdev.c:113
>  chrdev_open+0x4d9/0x600 fs/char_dev.c:413
> 
> In dvb_device_open(), a reference to dvbdev is acquired via
> dvb_device_get(dvbdev) before invoking file->f_op->open(), and that
> reference is dropped via dvb_device_put(dvbdev) if file->f_op->open()
> returns an error. Inside __dvb_frontend_open(), dvb_generic_open() only
> decrements the open-user counters (dvbdev->readers or dvbdev->writers and
> dvbdev->users) without taking an extra reference. When a later step in
> __dvb_frontend_open() fails, such as mdev->enable_source() jumping to err2
> or dvb_frontend_start() returning an error (for instance -EINTR due to a
> pending signal) and jumping to err3, the unwind path called
> dvb_generic_release(). Because dvb_generic_release() also calls
> dvb_device_put(dvbdev) in addition to restoring the user counters,
> dvb_device_open() then dropped the reference a second time on the error
> return. Since a registered struct dvb_device starts with a reference count
> of 2 (held by fepriv->dvbdev and dvb_minors[minor]), two such failed open()
> calls drop the refcount to zero and free dvbdev while dvb_minors[minor]
> still points to it, causing a use-after-free when the next open() reads
> dvbdev->fops in dvb_device_open().
> 
> Fix this by replacing the dvb_generic_release() call on the err2 error path
> in __dvb_frontend_open() with direct restoration of dvbdev->readers or
> dvbdev->writers and dvbdev->users, leaving the reference drop to
> dvb_device_open(). Also update the kernel-doc comment for
> dvb_generic_release() in include/media/dvbdev.h to clarify that it drops
> the dvb_device reference and must only be called from a release() callback
> rather than to unwind dvb_generic_open() on an open() error path.
> 
> Fixes: a2dd235df435 ("media: dvbdev: drop refcount on error path in dvb_device_open()")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+1eb177ecc3943b883f0a@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=1eb177ecc3943b883f0a
> Link: https://syzkaller.appspot.com/ai_job?id=2d06106e-d292-4b44-989b-bb8a968787d4
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> To: "Dan Carpenter" <dan.carpenter@linaro.org>
> Cc: "Hans Verkuil" <hverkuil+cisco@kernel.org>
> Cc: "Ricardo Ribalda" <ribalda@chromium.org>
> 
> ---
> diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
> index 0286da57f..99414a90f 100644
> --- a/drivers/media/dvb-core/dvb_frontend.c
> +++ b/drivers/media/dvb-core/dvb_frontend.c
> @@ -2834,7 +2834,11 @@ static int __dvb_frontend_open(struct inode *inode, struct file *file)
>  	mutex_unlock(&fe->dvb->mdev_lock);
>  err2:
>  #endif
> -	dvb_generic_release(inode, file);
> +	if ((file->f_flags & O_ACCMODE) == O_RDONLY)
> +		dvbdev->readers++;
> +	else
> +		dvbdev->writers++;
> +	dvbdev->users++;
>  err1:
>  	if (dvbdev->users == -1 && fe->ops.ts_bus_ctrl)
>  		fe->ops.ts_bus_ctrl(fe, 0);
> diff --git a/include/media/dvbdev.h b/include/media/dvbdev.h
> index e5a00d126..2bffe9672 100644
> --- a/include/media/dvbdev.h
> +++ b/include/media/dvbdev.h
> @@ -349,8 +349,10 @@ int dvb_generic_open(struct inode *inode, struct file *file);
>   * @inode: pointer to &struct inode.
>   * @file: pointer to &struct file.
>   *
> - * Checks if a DVB devnode is still valid, and if the permissions are
> - * OK and decrement negative use count.
> + * Checks if a DVB devnode is still valid, restores the open use counts,
> + * and drops the &struct dvb_device reference acquired by dvb_device_open().
> + * Must only be called from a release() callback, not to unwind
> + * dvb_generic_open() on an open() error path.
>   */
>  int dvb_generic_release(struct inode *inode, struct file *file);
>  
> 
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
This patch duplicates the pending fix from Yousef Alhouseen:

https://lore.kernel.org/linux-media/20260628091844.37577-1-alhouseenyousef@gmail.com/

Both patches fix the same failed-open double put at the same enforcement
point by restoring the open counters without calling
dvb_generic_release().

The existing patch has now been tested with the older syzbot C and syz
reproducers, interrupted opens, allocation failures, busy-open behavior,
and the related unbind case. Please continue review in the existing
thread instead of sending a parallel patch.

The existing patch still needs a new revision with the Fixes tag changed
to a2dd235df435 and the additional syzbot report tags. The kernel-doc
clarification from this AI patch may also be folded into that revision.

#syz reject

-- 
Krystian Kaniewski
